--
-- PostgreSQL database dump
--

\restrict PU94SGxr7IaCjGw9uU4EKc7F9D71dF1grxuvqVxodo5JeDnm5FLqCmImB6GseAu

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: account_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.account_type (
    account_type_id integer NOT NULL,
    account_type_name character varying(50) NOT NULL,
    minimum_balance numeric(15,2) DEFAULT 0.00 NOT NULL,
    interest_rate numeric(5,2) DEFAULT 0.00 NOT NULL,
    effective_date date NOT NULL,
    CONSTRAINT account_type_interest_rate_check CHECK ((interest_rate >= (0)::numeric)),
    CONSTRAINT account_type_minimum_balance_check CHECK ((minimum_balance >= (0)::numeric))
);


ALTER TABLE public.account_type OWNER TO postgres;

--
-- Name: account_type_account_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.account_type_account_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.account_type_account_type_id_seq OWNER TO postgres;

--
-- Name: account_type_account_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.account_type_account_type_id_seq OWNED BY public.account_type.account_type_id;


--
-- Name: bank_account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank_account (
    account_id integer NOT NULL,
    customer_id integer NOT NULL,
    account_type_id integer NOT NULL,
    branch_id integer NOT NULL,
    opening_date date NOT NULL
);


ALTER TABLE public.bank_account OWNER TO postgres;

--
-- Name: bank_account_account_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_account_account_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bank_account_account_id_seq OWNER TO postgres;

--
-- Name: bank_account_account_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_account_account_id_seq OWNED BY public.bank_account.account_id;


--
-- Name: bank_branch; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank_branch (
    branch_id integer NOT NULL,
    branch_name character varying(100) NOT NULL,
    district_name character varying(100) NOT NULL,
    branch_manager character varying(100) NOT NULL,
    opening_date date NOT NULL
);


ALTER TABLE public.bank_branch OWNER TO postgres;

--
-- Name: bank_branch_branch_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_branch_branch_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bank_branch_branch_id_seq OWNER TO postgres;

--
-- Name: bank_branch_branch_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_branch_branch_id_seq OWNED BY public.bank_branch.branch_id;


--
-- Name: bank_card; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank_card (
    card_id integer NOT NULL,
    account_id integer NOT NULL,
    card_number character varying(20) NOT NULL,
    card_type character varying(20) NOT NULL,
    issue_date date NOT NULL,
    CONSTRAINT bank_card_card_type_check CHECK ((lower((card_type)::text) = ANY (ARRAY['debit'::text, 'credit'::text])))
);


ALTER TABLE public.bank_card OWNER TO postgres;

--
-- Name: bank_card_card_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_card_card_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bank_card_card_id_seq OWNER TO postgres;

--
-- Name: bank_card_card_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_card_card_id_seq OWNED BY public.bank_card.card_id;


--
-- Name: bank_employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank_employee (
    employee_id integer NOT NULL,
    branch_id integer NOT NULL,
    employee_name character varying(100) NOT NULL,
    employee_position character varying(50) NOT NULL,
    employment_date date NOT NULL
);


ALTER TABLE public.bank_employee OWNER TO postgres;

--
-- Name: bank_employee_employee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_employee_employee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bank_employee_employee_id_seq OWNER TO postgres;

--
-- Name: bank_employee_employee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_employee_employee_id_seq OWNED BY public.bank_employee.employee_id;


--
-- Name: beneficiary; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.beneficiary (
    beneficiary_id integer NOT NULL,
    customer_id integer NOT NULL,
    beneficiary_name character varying(100) NOT NULL,
    beneficiary_account character varying(30) NOT NULL,
    registration_date date NOT NULL
);


ALTER TABLE public.beneficiary OWNER TO postgres;

--
-- Name: beneficiary_beneficiary_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.beneficiary_beneficiary_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.beneficiary_beneficiary_id_seq OWNER TO postgres;

--
-- Name: beneficiary_beneficiary_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.beneficiary_beneficiary_id_seq OWNED BY public.beneficiary.beneficiary_id;


--
-- Name: branch_target; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.branch_target (
    target_id integer NOT NULL,
    branch_id integer NOT NULL,
    account_type_id integer NOT NULL,
    target_year integer NOT NULL,
    target_amount numeric(15,2) NOT NULL,
    CONSTRAINT branch_target_target_amount_check CHECK ((target_amount >= (0)::numeric)),
    CONSTRAINT branch_target_target_year_check CHECK ((target_year >= 2000))
);


ALTER TABLE public.branch_target OWNER TO postgres;

--
-- Name: branch_target_target_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.branch_target_target_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.branch_target_target_id_seq OWNER TO postgres;

--
-- Name: branch_target_target_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.branch_target_target_id_seq OWNED BY public.branch_target.target_id;


--
-- Name: collateral; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.collateral (
    collateral_id integer NOT NULL,
    loan_id integer NOT NULL,
    collateral_type character varying(50) NOT NULL,
    collateral_value numeric(15,2) NOT NULL,
    registration_date date NOT NULL,
    CONSTRAINT collateral_collateral_value_check CHECK ((collateral_value > (0)::numeric))
);


ALTER TABLE public.collateral OWNER TO postgres;

--
-- Name: collateral_collateral_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.collateral_collateral_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.collateral_collateral_id_seq OWNER TO postgres;

--
-- Name: collateral_collateral_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.collateral_collateral_id_seq OWNED BY public.collateral.collateral_id;


--
-- Name: currency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.currency (
    currency_id integer NOT NULL,
    currency_code character(3) NOT NULL,
    currency_name character varying(50) NOT NULL,
    exchange_rate numeric(15,4) NOT NULL,
    effective_date date NOT NULL,
    CONSTRAINT currency_exchange_rate_check CHECK ((exchange_rate > (0)::numeric))
);


ALTER TABLE public.currency OWNER TO postgres;

--
-- Name: currency_currency_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.currency_currency_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.currency_currency_id_seq OWNER TO postgres;

--
-- Name: currency_currency_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.currency_currency_id_seq OWNED BY public.currency.currency_id;


--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customer_id integer NOT NULL,
    national_id character varying(20) NOT NULL,
    customer_name character varying(100) NOT NULL,
    customer_type character varying(20) NOT NULL,
    registration_date date NOT NULL,
    CONSTRAINT customer_customer_type_check CHECK ((upper((customer_type)::text) = ANY (ARRAY['INDIVIDUAL'::text, 'COMPANY'::text])))
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: customer_complaint; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer_complaint (
    complaint_id integer NOT NULL,
    customer_id integer NOT NULL,
    employee_id integer,
    complaint_date date NOT NULL,
    complaint_status character varying(20) DEFAULT 'Open'::character varying NOT NULL,
    CONSTRAINT customer_complaint_complaint_status_check CHECK ((lower((complaint_status)::text) = ANY (ARRAY['open'::text, 'in progress'::text, 'resolved'::text, 'closed'::text])))
);


ALTER TABLE public.customer_complaint OWNER TO postgres;

--
-- Name: customer_complaint_complaint_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_complaint_complaint_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_complaint_complaint_id_seq OWNER TO postgres;

--
-- Name: customer_complaint_complaint_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_complaint_complaint_id_seq OWNED BY public.customer_complaint.complaint_id;


--
-- Name: customer_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_customer_id_seq OWNER TO postgres;

--
-- Name: customer_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_customer_id_seq OWNED BY public.customer.customer_id;


--
-- Name: deposit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deposit (
    deposit_id integer NOT NULL,
    account_id integer NOT NULL,
    currency_id integer NOT NULL,
    deposit_date date NOT NULL,
    deposit_amount numeric(15,2) NOT NULL,
    CONSTRAINT deposit_deposit_amount_check CHECK ((deposit_amount > (0)::numeric))
);


ALTER TABLE public.deposit OWNER TO postgres;

--
-- Name: deposit_deposit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.deposit_deposit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deposit_deposit_id_seq OWNER TO postgres;

--
-- Name: deposit_deposit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.deposit_deposit_id_seq OWNED BY public.deposit.deposit_id;


--
-- Name: fixed_deposit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fixed_deposit (
    fixed_deposit_id integer NOT NULL,
    account_id integer NOT NULL,
    currency_id integer NOT NULL,
    principal_amount numeric(15,2) NOT NULL,
    maturity_date date NOT NULL,
    CONSTRAINT fixed_deposit_principal_amount_check CHECK ((principal_amount > (0)::numeric))
);


ALTER TABLE public.fixed_deposit OWNER TO postgres;

--
-- Name: fixed_deposit_fixed_deposit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fixed_deposit_fixed_deposit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fixed_deposit_fixed_deposit_id_seq OWNER TO postgres;

--
-- Name: fixed_deposit_fixed_deposit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fixed_deposit_fixed_deposit_id_seq OWNED BY public.fixed_deposit.fixed_deposit_id;


--
-- Name: guarantor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.guarantor (
    guarantor_id integer NOT NULL,
    loan_id integer NOT NULL,
    guarantor_name character varying(100) NOT NULL,
    guarantor_phone character varying(20) NOT NULL,
    guaranteed_amount numeric(15,2) NOT NULL,
    CONSTRAINT guarantor_guaranteed_amount_check CHECK ((guaranteed_amount > (0)::numeric))
);


ALTER TABLE public.guarantor OWNER TO postgres;

--
-- Name: guarantor_guarantor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.guarantor_guarantor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.guarantor_guarantor_id_seq OWNER TO postgres;

--
-- Name: guarantor_guarantor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.guarantor_guarantor_id_seq OWNED BY public.guarantor.guarantor_id;


--
-- Name: insurance_policy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insurance_policy (
    policy_id integer NOT NULL,
    customer_id integer NOT NULL,
    loan_id integer,
    policy_type character varying(50) NOT NULL,
    premium_amount numeric(15,2) NOT NULL,
    CONSTRAINT insurance_policy_premium_amount_check CHECK ((premium_amount >= (0)::numeric))
);


ALTER TABLE public.insurance_policy OWNER TO postgres;

--
-- Name: insurance_policy_policy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.insurance_policy_policy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.insurance_policy_policy_id_seq OWNER TO postgres;

--
-- Name: insurance_policy_policy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.insurance_policy_policy_id_seq OWNED BY public.insurance_policy.policy_id;


--
-- Name: loan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loan (
    loan_id integer NOT NULL,
    customer_id integer NOT NULL,
    loan_type_id integer NOT NULL,
    employee_id integer NOT NULL,
    loan_amount numeric(15,2) NOT NULL,
    CONSTRAINT loan_loan_amount_check CHECK ((loan_amount > (0)::numeric))
);


ALTER TABLE public.loan OWNER TO postgres;

--
-- Name: loan_loan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loan_loan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loan_loan_id_seq OWNER TO postgres;

--
-- Name: loan_loan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loan_loan_id_seq OWNED BY public.loan.loan_id;


--
-- Name: loan_repayment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loan_repayment (
    repayment_id integer NOT NULL,
    loan_id integer NOT NULL,
    account_id integer NOT NULL,
    repayment_date date NOT NULL,
    repayment_amount numeric(15,2) NOT NULL,
    CONSTRAINT loan_repayment_repayment_amount_check CHECK ((repayment_amount > (0)::numeric))
);


ALTER TABLE public.loan_repayment OWNER TO postgres;

--
-- Name: loan_repayment_repayment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loan_repayment_repayment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loan_repayment_repayment_id_seq OWNER TO postgres;

--
-- Name: loan_repayment_repayment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loan_repayment_repayment_id_seq OWNED BY public.loan_repayment.repayment_id;


--
-- Name: loan_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loan_type (
    loan_type_id integer NOT NULL,
    loan_type_name character varying(50) NOT NULL,
    interest_rate numeric(5,2) NOT NULL,
    maximum_period_months integer NOT NULL,
    effective_date date NOT NULL,
    CONSTRAINT loan_type_interest_rate_check CHECK ((interest_rate >= (0)::numeric)),
    CONSTRAINT loan_type_maximum_period_months_check CHECK ((maximum_period_months > 0))
);


ALTER TABLE public.loan_type OWNER TO postgres;

--
-- Name: loan_type_loan_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loan_type_loan_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loan_type_loan_type_id_seq OWNER TO postgres;

--
-- Name: loan_type_loan_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loan_type_loan_type_id_seq OWNED BY public.loan_type.loan_type_id;


--
-- Name: mobile_banking; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mobile_banking (
    mobile_banking_id integer NOT NULL,
    customer_id integer NOT NULL,
    account_id integer NOT NULL,
    phone_number character varying(20) NOT NULL,
    registration_date date NOT NULL
);


ALTER TABLE public.mobile_banking OWNER TO postgres;

--
-- Name: mobile_banking_mobile_banking_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.mobile_banking_mobile_banking_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mobile_banking_mobile_banking_id_seq OWNER TO postgres;

--
-- Name: mobile_banking_mobile_banking_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.mobile_banking_mobile_banking_id_seq OWNED BY public.mobile_banking.mobile_banking_id;


--
-- Name: withdrawal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.withdrawal (
    withdrawal_id integer NOT NULL,
    account_id integer NOT NULL,
    employee_id integer NOT NULL,
    withdrawal_date date NOT NULL,
    withdrawal_amount numeric(15,2) NOT NULL,
    CONSTRAINT withdrawal_withdrawal_amount_check CHECK ((withdrawal_amount > (0)::numeric))
);


ALTER TABLE public.withdrawal OWNER TO postgres;

--
-- Name: withdrawal_withdrawal_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.withdrawal_withdrawal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.withdrawal_withdrawal_id_seq OWNER TO postgres;

--
-- Name: withdrawal_withdrawal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.withdrawal_withdrawal_id_seq OWNED BY public.withdrawal.withdrawal_id;


--
-- Name: account_type account_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_type ALTER COLUMN account_type_id SET DEFAULT nextval('public.account_type_account_type_id_seq'::regclass);


--
-- Name: bank_account account_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_account ALTER COLUMN account_id SET DEFAULT nextval('public.bank_account_account_id_seq'::regclass);


--
-- Name: bank_branch branch_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_branch ALTER COLUMN branch_id SET DEFAULT nextval('public.bank_branch_branch_id_seq'::regclass);


--
-- Name: bank_card card_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_card ALTER COLUMN card_id SET DEFAULT nextval('public.bank_card_card_id_seq'::regclass);


--
-- Name: bank_employee employee_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_employee ALTER COLUMN employee_id SET DEFAULT nextval('public.bank_employee_employee_id_seq'::regclass);


--
-- Name: beneficiary beneficiary_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.beneficiary ALTER COLUMN beneficiary_id SET DEFAULT nextval('public.beneficiary_beneficiary_id_seq'::regclass);


--
-- Name: branch_target target_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.branch_target ALTER COLUMN target_id SET DEFAULT nextval('public.branch_target_target_id_seq'::regclass);


--
-- Name: collateral collateral_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.collateral ALTER COLUMN collateral_id SET DEFAULT nextval('public.collateral_collateral_id_seq'::regclass);


--
-- Name: currency currency_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.currency ALTER COLUMN currency_id SET DEFAULT nextval('public.currency_currency_id_seq'::regclass);


--
-- Name: customer customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN customer_id SET DEFAULT nextval('public.customer_customer_id_seq'::regclass);


--
-- Name: customer_complaint complaint_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_complaint ALTER COLUMN complaint_id SET DEFAULT nextval('public.customer_complaint_complaint_id_seq'::regclass);


--
-- Name: deposit deposit_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deposit ALTER COLUMN deposit_id SET DEFAULT nextval('public.deposit_deposit_id_seq'::regclass);


--
-- Name: fixed_deposit fixed_deposit_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixed_deposit ALTER COLUMN fixed_deposit_id SET DEFAULT nextval('public.fixed_deposit_fixed_deposit_id_seq'::regclass);


--
-- Name: guarantor guarantor_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guarantor ALTER COLUMN guarantor_id SET DEFAULT nextval('public.guarantor_guarantor_id_seq'::regclass);


--
-- Name: insurance_policy policy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurance_policy ALTER COLUMN policy_id SET DEFAULT nextval('public.insurance_policy_policy_id_seq'::regclass);


--
-- Name: loan loan_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan ALTER COLUMN loan_id SET DEFAULT nextval('public.loan_loan_id_seq'::regclass);


--
-- Name: loan_repayment repayment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan_repayment ALTER COLUMN repayment_id SET DEFAULT nextval('public.loan_repayment_repayment_id_seq'::regclass);


--
-- Name: loan_type loan_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan_type ALTER COLUMN loan_type_id SET DEFAULT nextval('public.loan_type_loan_type_id_seq'::regclass);


--
-- Name: mobile_banking mobile_banking_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mobile_banking ALTER COLUMN mobile_banking_id SET DEFAULT nextval('public.mobile_banking_mobile_banking_id_seq'::regclass);


--
-- Name: withdrawal withdrawal_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.withdrawal ALTER COLUMN withdrawal_id SET DEFAULT nextval('public.withdrawal_withdrawal_id_seq'::regclass);


--
-- Data for Name: account_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.account_type (account_type_id, account_type_name, minimum_balance, interest_rate, effective_date) FROM stdin;
1	Ordinary Savings Account	1000.00	2.50	2010-01-01
2	Classic Current Account	5000.00	0.00	2010-01-01
3	Corporate Checking Account	100000.00	0.50	2010-01-01
4	Haba na Habi Youth Account	0.00	3.00	2011-06-15
5	Super Salary Account	0.00	1.20	2011-06-15
6	Ejo Heza Premium Savings	50000.00	5.50	2012-03-01
7	SME Business Growth Account	25000.00	1.00	2012-03-01
8	Student Smart Wallet	0.00	2.00	2012-09-01
9	Senior Citizen Golden Savings	10000.00	4.00	2013-01-15
10	Fixed Deposit 3-Month Tier 1	500000.00	6.00	2013-05-01
11	Fixed Deposit 6-Month Tier 1	500000.00	6.75	2013-05-01
12	Fixed Deposit 12-Month Tier 1	500000.00	7.50	2013-05-01
13	Fixed Deposit 3-Month Tier 2	5000000.00	7.00	2013-05-01
14	Fixed Deposit 6-Month Tier 2	5000000.00	7.75	2013-05-01
15	Fixed Deposit 12-Month Tier 2	5000000.00	8.50	2013-05-01
16	Danyaza Micro-Retail Account	500.00	1.50	2014-01-10
17	Imberhe Agro-Cooperative Checking	10000.00	1.75	2014-04-01
18	Women Empowerment Savings Fund	2000.00	4.50	2014-10-15
19	USD Foreign Currency Account	100.00	0.25	2015-01-01
20	EUR Foreign Currency Account	100.00	0.15	2015-01-01
21	GBP Foreign Currency Account	100.00	0.30	2015-01-01
22	KES Regional Trade Checking	10000.00	0.75	2015-06-01
23	UGX Regional Trade Checking	50000.00	0.80	2015-06-01
24	Elite Private Banking Club	2500000.00	3.50	2016-01-20
25	Diaspora Special Savings Account	5000.00	3.25	2016-07-15
26	Treasury Linked High Yield Account	10000000.00	9.00	2017-03-01
27	Children Dream Starter Account	5000.00	3.75	2017-06-01
28	NGO Operating Expenditure Vault	50000.00	0.00	2017-11-01
29	Government Institutional Checking	0.00	0.00	2018-01-01
30	Religious Organizations Trust Account	5000.00	2.00	2018-05-15
31	Equity Digital Solo Account	0.00	1.00	2019-02-01
32	Merchant Settlement Float Account	10000.00	0.50	2019-08-12
33	Call Deposit Flexible Account	2000000.00	4.25	2020-01-15
34	Escrow Milestone Trust Account	50000.00	0.00	2020-05-01
35	Staff Asset Building Scheme	0.00	5.00	2020-09-01
36	Umuganda Community Clean Clean Fund	1000.00	1.50	2021-01-01
37	Agribusiness Yield Optimization Fund	20000.00	4.80	2021-04-15
38	E-Commerce Gateway Escrow	100000.00	0.00	2021-10-10
39	Green Energy Investment Savings	50000.00	5.25	2022-01-15
40	Kigali Tech Start-up Flexible Account	15000.00	1.10	2022-06-01
41	Real Estate Escrow Clearing Pool	500000.00	0.00	2022-11-20
42	Hotel and Tourism Recovery Fund	100000.00	2.15	2023-02-15
43	Transport Sacco Liquidity Checking	25000.00	1.90	2023-05-01
44	Medical Practitioners Premium Account	50000.00	3.00	2023-08-20
45	Legal Chambers Clients Trust Account	200000.00	0.50	2023-11-01
46	Importers Trade Line Escrow	1000000.00	0.20	2024-01-10
47	Exporters Incentive Yield Savings	50000.00	4.00	2024-03-15
48	Education Sector Infrastructure Trust	500000.00	3.85	2024-06-01
49	Micro-Insurance Premium Escrow	10000.00	0.00	2024-09-15
50	Mining Concession Operators Checking	500000.00	1.30	2024-12-01
51	Telecom Mobile Money Trust Float	50000000.00	4.10	2025-01-15
52	Manufacturing Plant Working Capital	2000000.00	0.90	2025-03-01
53	Aviation Infrastructure Management Account	10000000.00	1.50	2025-05-20
54	Coffee Washing Station Seasonal Line	50000.00	2.25	2025-07-01
55	Tea Estate Operations Settlement Account	50000.00	2.20	2025-07-15
56	Horticulture Export Green Box Savings	25000.00	4.40	2025-09-01
57	Information Technology R&D Reserve	100000.00	3.10	2025-11-15
58	Creative Industry Artists Starter	0.00	2.25	2026-01-10
59	Sports Federations Operating Account	50000.00	0.50	2026-02-20
60	Cross-Border Wholesalers Daily Escrow	200000.00	0.85	2026-04-01
61	Special Economic Zone Corporate Vault	5000000.00	1.80	2026-05-15
62	Alternative Energy Equipment Savings	30000.00	5.10	2026-06-01
63	Construction Contractors Retainage Trust	1000000.00	0.00	2026-06-30
64	Pharmacy Network Bulk Procurement Checking	150000.00	1.15	2026-07-10
65	Digital Nomads Global Currency Account	50000.00	2.00	2026-07-15
66	Logistics and Fleet Operations Clearing	250000.00	0.70	2010-06-01
67	Textile Factories Equipment Upgrade Savings	500000.00	4.90	2011-02-15
68	Livestock Breeders Dairy Co-op Account	5000.00	3.15	2012-05-20
69	Fisheries Development Lake Kivu Fund	15000.00	3.40	2013-08-11
70	Urban Housing Cooperatives Collection Pool	100000.00	2.80	2014-03-24
71	Ecotourism Lodges Revenue Management	300000.00	1.45	2014-09-05
72	Microfinance Institutions Liquidity Reserve	2500000.00	5.00	2015-04-18
73	Public Transport Bus Operators Checking	40000.00	1.10	2015-11-30
74	Artisanal Mining Cooperatives Vault	100000.00	1.60	2016-04-02
75	Private Security Firms Payroll Ledger	20000.00	0.40	2016-09-14
76	Waste Management and Recycling Enterprise	30000.00	2.75	2017-02-27
77	Water Sanitation Project Milestone Escrow	1500000.00	0.00	2017-08-08
78	Rural Electrification Phase 2 Tender Pool	3000000.00	0.00	2018-03-19
79	Specialized Medical Clinics Equipment Fund	100000.00	4.20	2018-10-05
80	Primary Schools Free Feed Program Account	0.00	1.00	2019-01-15
81	Secondary Schools Capital Expansion Pool	250000.00	3.50	2019-05-22
82	Technical Colleges Vocational Training Fund	100000.00	3.20	2019-09-11
83	Local Seed Producers Incubation Account	10000.00	4.60	2020-02-18
84	Organic Fertilizer Plant Operations Pool	75000.00	1.85	2020-07-04
85	Irrigation Schemes Maintenance Reserve	50000.00	3.00	2020-11-12
86	Veterinary Drug Wholesalers Import Line	200000.00	0.90	2021-03-25
87	Handicrafts Women Weaving Guild Account	1000.00	4.75	2021-08-01
88	Leather Tanneries Processing Reserve	300000.00	2.10	2021-12-15
89	Edible Oil Refiners Raw Materials Pool	500000.00	1.40	2022-04-30
90	Bakery Networks Industrial Wheat Escrow	150000.00	0.50	2022-09-09
91	Animal Feed Mills Processing Expansion Fund	250000.00	3.95	2023-01-24
92	Packaging Materials Local Supply Chain	80000.00	2.50	2023-06-18
93	Printing and Publishing Institutional Ledger	40000.00	0.60	2023-10-05
94	Garment Factories Domestic Sourcing Pool	200000.00	3.70	2024-02-11
95	Footwear Manufacturers Association Fund	30000.00	2.85	2024-07-22
96	Soap and Detergent Producers Working Capital	120000.00	1.35	2024-11-05
97	Plastic Recycling Collection Hub Account	15000.00	3.30	2025-02-14
98	Biomedical Waste Plant Infrastructure Fund	1000000.00	4.85	2025-06-30
99	Electronic Waste Recovery Incentive Pool	5000.00	4.00	2025-10-12
100	Green Building Materials Research Fund	500000.00	5.50	2026-03-19
\.


--
-- Data for Name: bank_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank_account (account_id, customer_id, account_type_id, branch_id, opening_date) FROM stdin;
1	1	1	1	2020-01-15
2	2	2	1	2020-01-20
3	3	1	2	2020-02-11
4	4	3	2	2020-03-05
5	5	1	3	2020-03-18
6	6	2	3	2020-04-12
7	7	4	4	2020-05-22
8	8	1	4	2020-06-02
9	9	2	5	2020-07-19
10	10	3	5	2020-08-11
11	11	1	6	2020-08-30
12	12	5	6	2020-09-14
13	13	1	7	2020-10-05
14	14	2	7	2020-11-23
15	15	3	8	2020-12-01
16	16	1	8	2021-01-10
17	17	4	9	2021-01-27
18	18	1	9	2021-02-14
19	19	2	10	2021-03-03
20	20	5	10	2021-03-25
21	21	1	11	2021-04-11
22	22	3	11	2021-05-09
23	23	1	12	2021-06-17
24	24	2	12	2021-07-02
25	25	4	13	2021-07-22
26	26	1	13	2021-08-14
27	27	2	14	2021-09-05
28	28	3	14	2021-10-12
29	29	1	15	2021-11-01
30	30	5	15	2021-11-19
31	31	1	16	2021-12-15
32	32	2	16	2022-01-08
33	33	3	17	2022-01-29
34	34	1	17	2022-02-14
35	35	4	18	2022-03-11
36	36	1	18	2022-04-02
37	37	2	19	2022-04-25
38	38	3	19	2022-05-18
39	39	1	20	2022-06-09
40	40	5	20	2022-07-01
41	41	1	21	2022-07-20
42	42	2	21	2022-08-14
43	43	3	22	2022-09-02
44	44	1	22	2022-09-27
45	45	4	23	2022-10-15
46	46	1	23	2022-11-08
47	47	2	24	2022-11-30
48	48	3	24	2022-12-19
49	49	1	25	2023-01-11
50	50	5	25	2023-02-05
51	51	1	1	2023-02-28
52	52	2	2	2023-03-17
53	53	3	3	2023-04-12
54	54	1	4	2023-05-01
55	55	4	5	2023-05-24
56	56	1	6	2023-06-15
57	57	2	7	2023-07-09
58	58	3	8	2023-08-02
59	59	1	9	2023-08-25
60	60	5	10	2023-09-14
61	61	1	11	2023-10-05
62	62	2	12	2023-11-01
63	63	3	13	2023-11-23
64	64	1	14	2023-12-12
65	65	4	15	2024-01-10
66	66	1	16	2024-02-04
67	67	2	17	2024-02-28
68	68	3	18	2024-03-19
69	69	1	19	2024-04-11
70	70	5	20	2024-05-02
71	71	1	21	2024-05-25
72	72	2	22	2024-06-14
73	73	3	23	2024-07-08
74	74	1	24	2024-08-01
75	75	4	25	2024-08-22
76	76	1	1	2024-09-15
77	77	2	2	2024-10-10
78	78	3	3	2024-11-03
79	79	1	4	2024-11-27
80	80	5	5	2024-12-18
81	81	1	6	2025-01-12
82	82	2	7	2025-02-05
83	83	3	8	2025-02-28
84	84	1	9	2025-03-22
85	85	4	10	2025-04-15
86	86	1	11	2025-05-09
87	87	2	12	2025-06-01
88	88	3	13	2025-06-25
89	89	1	14	2025-07-18
90	90	5	15	2025-08-12
91	91	1	16	2025-09-05
92	92	2	17	2025-10-01
93	93	3	18	2025-10-24
94	94	1	19	2025-11-15
95	95	4	20	2025-12-10
96	96	1	21	2026-01-05
97	97	2	22	2026-02-01
98	98	3	23	2026-03-03
99	99	1	24	2026-04-12
100	100	5	25	2026-05-20
888	888	1	1	2026-01-10
889	889	1	1	2026-01-11
1601	1601	1	1	2026-01-05
\.


--
-- Data for Name: bank_branch; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank_branch (branch_id, branch_name, district_name, branch_manager, opening_date) FROM stdin;
1	Kigali Main Branch	Nyarugenge	James Karangwa	2011-10-01
2	Remera Branch	Gasabo	Solange Akaliza	2012-03-15
3	Kicukiro Centre Branch	Kicukiro	Albert Nsengiyumva	2012-08-20
4	Nyabugogo Market Branch	Nyarugenge	Beata Mukamana	2013-01-10
5	Musanze Hub	Musanze	Emmanuel Rwigamba	2013-05-22
6	Rubavu Border Branch	Rubavu	Chantal Nyinawumuntu	2013-11-05
7	Huye University Branch	Huye	Jean de Dieu Niyonsaba	2014-02-18
8	Rwamagana Corporate Plaza	Rwamagana	Alice Umutoni	2014-06-30
9	Muhanga Business District	Muhanga	Charles Munyaneza	2014-10-12
10	Rusizi Border Post	Rusizi	Esperance Mukasangwa	2015-01-25
11	Gicumbi Heights	Gicumbi	Olivier Hakizimana	2015-04-14
12	Kayonza Crossroads	Kayonza	Marie Claire Uwase	2015-08-08
13	Nyamagabe Town Centre	Nyamagabe	Patrick Niyomugabo	2015-12-12
14	Karongi Lakefront	Karongi	Divine Mutoni	2016-03-19
15	Nyagatare Cattle Country	Nyagatare	Eric Kwizera	2016-07-01
16	Nyanza Heritage Branch	Nyanza	Grace Umutoni	2016-10-24
17	Bugesera Airport Zone	Bugesera	Thierry Gasana	2017-02-11
18	Gatsibo Agro Branch	Gatsibo	Sonia Uwera	2017-05-30
19	Rulindo Mining Town	Rulindo	Francois Xavier Habimana	2017-09-14
20	Ngororero Trading Center	Ngororero	Claudine Murekatete	2018-01-18
21	Gisagara Border Outlet	Gisagara	David Nkurunziza	2018-04-05
22	Burera Lakes Branch	Burera	Sandrine Isimbi	2018-07-22
23	Rutsiro Hills Office	Rutsiro	Paul Kagame Nsengimana	2018-11-11
24	Nyamasheke Tea Zone	Nyamasheke	Josiane Umwali	2019-02-27
25	Kamonyi Tollgate	Kamonyi	Richard Gakuba	2019-06-15
26	Ruhango Rice Valley	Ruhango	Aimable Murenzi	2019-09-09
27	Ngoma Banana Junction	Ngoma	Clementine Uwimana	2019-12-20
28	Kirehe East Gate	Kirehe	Vincent Karangwa	2020-03-14
29	Nyabihu Potato Hub	Nyabihu	Alphonse Nteziryayo	2020-06-25
30	Gakenke Coffee Station	Gakenke	Francine Uwamahoro	2020-10-05
31	CHUK Hospital Branch	Nyarugenge	Theoneste Bizimana	2020-12-15
32	Kigali Heights Premium	Gasabo	Aline Mwiza	2021-01-11
33	Gikondo Industrial Zone	Kicukiro	Justin Rugamba	2021-02-28
34	Kimironko Market Plaza	Gasabo	Pacifique Nishimwe	2021-04-18
35	Kacyiru Ministries Block	Gasabo	Yvonne Gaju	2021-06-05
36	Kigali Innovation City	Gasabo	Aloys Ngabonziza	2021-07-22
37	Kigali SEZ Phase 1	Kicukiro	Denise Ujeneza	2021-09-14
38	Nyamirambo Stadium Road	Nyarugenge	Christian Muhire	2021-11-01
39	Kanyinya Transit Station	Nyarugenge	Annet Tumukunde	2021-12-19
40	Masaka District Hospital Area	Kicukiro	Gerard Kanamugire	2022-02-02
41	Kanombe Airport Terminal	Kicukiro	Diane Keza	2022-03-25
42	Gatsata Logistics Yard	Gasabo	Prosper Mutabazi	2022-05-14
43	Jabana Power Zone	Gasabo	Felicien Munyeshyaka	2022-07-01
44	Rusororo Estates Annex	Gasabo	Noella Uwera	2022-08-19
45	Kabuga Town Square	Kicukiro	Joseph Nsengiyumva	2022-10-04
46	Bumbogo Industrial Corner	Gasabo	Honorine Umuhoza	2022-11-28
47	Gahanga Olympic Stadium Plaza	Kicukiro	Gilbert Nshimiye	2023-01-15
48	Nyarugenge Car Free Zone	Nyarugenge	Rebeka Nyiratunga	2023-02-20
49	Kicukiro Niboye Branch	Kicukiro	Dominique Savio Nsabimana	2023-04-03
50	Kiyovu Banking Enclave	Nyarugenge	Esther Mutoniwase	2023-05-18
51	Muhima Automobile Row	Nyarugenge	Gervais Twagirayezu	2023-07-09
52	Kimihurura Convention Hub	Gasabo	Alexandre Mbonimpa	2023-08-25
53	Remera Giporoso Junction	Gasabo	Vanessa Teta	2023-10-12
54	Kagarama Residential Branch	Kicukiro	Fabien Mvuyekure	2023-11-30
55	Gatenga Artisans Village	Kicukiro	Clarisse Uwambaye	2024-01-15
56	Magerwa Customs Terminal	Kicukiro	Egide Kayitare	2024-02-28
57	Kigali City Market Express	Nyarugenge	Fiona Kamikazi	2024-04-11
58	Nyabugogo Taxi Park Mini	Nyarugenge	Augustin Ndagijimana	2024-05-25
59	Kiziba Settlement Bureau	Karongi	Kevine Uwase	2024-07-08
60	Mugonero Hospital Annex	Karongi	Juvenal Habyarimana	2024-08-20
61	Rubavu Port Terminal	Rubavu	Serge Ndayishimiye	2024-10-02
62	Mahoko Market Branch	Rubavu	Ruth Gakire	2024-11-15
63	Musanze Volcanoes Gateway	Musanze	Claude Ntezimana	2024-12-22
64	Kinigi Tourism Post	Musanze	Leila Umuhire	2025-02-05
65	Huye Taba Office	Huye	Marc Niyonsaba	2025-03-20
66	Rwamagana Rice Mills Outpost	Rwamagana	Assumpta Mukandoli	2025-05-02
67	Muhanga Kabgayi Corner	Muhanga	Sylvestre Ngendahimana	2025-06-15
68	Rusizi Kamembe Airport Corner	Rusizi	Sifa Uwimana	2025-07-28
69	Gicumbi Byumba Center	Gicumbi	Phocas Mutarambirwa	2025-09-09
70	Kayonza Mukarange Hub	Kayonza	Regis Mugiraneza	2025-10-24
71	Nyamagabe Kigeme Station	Nyamagabe	Brenda Umutoniwase	2025-12-05
72	Nyagatare University Outpost	Nyagatare	Chrysostome Habineza	2026-01-18
73	Bugesera Nyamata Town	Bugesera	Pascale Uwera	2026-03-02
74	Gatsibo Kabarore Plaza	Gatsibo	Cedrick Nsengiyumva	2026-04-14
75	Rulindo Base Trading Center	Rulindo	Gabriella Akaliza	2026-05-28
76	Byumba Town Core	Gicumbi	Jean Claude Mugisha	2012-05-14
77	Kabaya Village Station	Ngororero	Michel Bizimungu	2016-08-11
78	Nyanza Bus Station Depot	Nyanza	Peace Uwasingizwe	2017-11-03
79	Kagitumba Border Express	Nyagatare	Valens Niyitegeka	2019-04-29
80	Rusumo Border Counter	Kirehe	Benjamin Bigirimana	2021-08-12
81	Cyanika Customs Bureau	Burera	Audrey Umurerwa	2022-06-23
82	Gisenyi Town Promenade	Rubavu	Anatole Rukundo	2014-04-12
83	Kibirizi Hospital Vault	Nyanza	Gisele Uwineza	2018-09-19
84	Murambi District Block	Rulindo	Olivier Nizeyimana	2020-01-05
85	Runda Commercial Strip	Kamonyi	Ange Simone Uwase	2022-03-14
86	Kigembe Savings Point	Gisagara	Gaspard Karuranga	2023-09-02
87	Mukamira Dairy Junction	Nyabihu	Solange Mutoni	2024-05-18
88	Shyorongi Gateway	Rulindo	Eric Rwigamba	2025-08-30
89	Kinihira Tea Plant Outlet	Rulindo	Jean Paul Ndayisaba	2015-06-11
90	Bugarama Hot Springs Post	Rusizi	Chantal Mukamana	2017-02-24
91	Kirambo Market Counter	Burera	Dieudonne Twagirimana	2019-07-16
92	Ntende Factory Branch	Gatsibo	Liliane Umutesi	2021-03-03
93	Mwendo Rice Processing	Ruhango	Bosco Ruzindana	2022-10-10
94	Gashora Innovation Hub Plaza	Bugesera	Angelique Mukamurenzi	2023-12-12
95	Miyove Transit Counter	Gicumbi	Francois Xavier Habimana	2024-06-01
96	Cimerwa Cement Plant Post	Rusizi	Claudine Murekatete	2024-11-20
97	Kinazi Cassava Plant Station	Ruhango	David Nkurunziza	2025-04-05
98	Gishari Police Training Base	Rwamagana	Sandrine Isimbi	2025-09-15
99	Mulindi Tea Estate Corner	Gicumbi	Paul Kagame Nsengimana	2026-02-11
100	Nzove Water Plant Annex	Nyarugenge	Josiane Umwali	2026-05-01
\.


--
-- Data for Name: bank_card; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank_card (card_id, account_id, card_number, card_type, issue_date) FROM stdin;
1	1	4111222233334441	debit	2024-01-16
2	2	4111222233334442	credit	2024-01-21
3	3	5111222233334443	debit	2024-01-23
4	4	5111222233334444	debit	2024-02-02
5	5	4222333344445555	credit	2024-02-15
6	6	4222333344445556	debit	2024-02-19
7	7	5222333344445557	debit	2024-03-03
8	8	5222333344445558	credit	2024-03-11
9	9	4333444455556669	debit	2024-03-16
10	10	4333444455556670	credit	2024-03-30
11	11	5333444455556671	debit	2024-04-03
12	12	5333444455556672	debit	2024-04-13
13	13	4444555566667773	credit	2024-04-26
14	14	4444555566667774	debit	2024-05-02
15	15	5444555566667775	debit	2024-05-10
16	16	5444555566667776	credit	2024-05-21
17	17	4555666677778887	credit	2024-06-03
18	18	4555666677778888	debit	2024-06-12
19	19	5555666677778889	debit	2024-06-25
20	20	5555666677778890	credit	2024-07-02
21	21	4666777788889991	debit	2024-07-16
22	22	4666777788889992	debit	2024-07-23
23	23	5666777788889993	credit	2024-08-06
24	24	5666777788889994	debit	2024-08-20
25	25	4777888899990095	debit	2024-09-02
26	26	4777888899990096	credit	2024-09-13
27	27	5777888899990097	debit	2024-09-28
28	28	5777888899990098	debit	2024-10-06
29	29	4888999900001199	credit	2024-10-19
30	30	4888999900001200	debit	2024-11-03
31	31	5888999900001201	credit	2024-11-15
32	32	5888999900001202	debit	2024-12-02
33	33	4999000011112203	debit	2024-12-16
34	34	4999000011112204	credit	2024-12-29
35	35	5999000011112205	debit	2025-01-09
36	36	5999000011112206	debit	2025-01-20
37	37	4000111122223307	credit	2025-02-03
38	38	4000111122223308	debit	2025-02-15
39	39	5000111122223309	debit	2025-03-02
40	40	5000111122223310	credit	2025-03-13
41	41	4122334455667711	debit	2025-03-26
42	42	4122334455667712	debit	2025-04-06
43	43	5122334455667713	credit	2025-04-19
44	44	5122334455667714	debit	2025-05-03
45	45	4233445566778815	credit	2025-05-16
46	46	4233445566778816	debit	2025-05-30
47	47	5233445566778817	debit	2025-06-12
48	48	5233445566778818	credit	2025-06-24
49	49	4344556677889919	debit	2025-07-05
50	50	4344556677889920	credit	2025-07-19
51	51	5344556677889921	credit	2025-08-02
52	52	5344556677889922	debit	2025-08-15
53	53	4455667788990023	debit	2025-09-03
54	54	4455667788990024	credit	2025-09-16
55	55	5455667788990025	credit	2025-10-02
56	56	5455667788990026	debit	2025-10-13
57	57	4566778899001127	debit	2025-10-27
58	58	4566778899001128	credit	2025-11-10
59	59	5566778899001129	credit	2025-11-24
60	60	5566778899001130	debit	2025-12-06
61	61	4677889900112231	debit	2025-12-20
62	62	4677889900112232	credit	2026-01-05
63	63	5677889900112233	debit	2026-01-16
64	64	5677889900112234	debit	2026-01-29
65	65	4788990011223335	credit	2026-02-11
66	66	4788990011223336	debit	2026-02-23
67	67	5788990011223337	debit	2026-03-06
68	68	5788990011223338	credit	2026-03-19
69	69	4899001122334439	credit	2026-04-02
70	70	4899001122334440	debit	2026-04-13
71	71	5899001122334441	debit	2026-04-27
72	72	5899001122334442	credit	2026-05-11
73	73	4900112233445543	credit	2026-05-25
74	74	4900112233445544	debit	2026-06-06
75	75	5900112233445544	debit	2026-06-19
76	76	5900112233445545	credit	2026-07-03
77	77	4011223344556646	debit	2026-07-15
78	78	4011223344556647	debit	2026-07-18
79	79	5011223344556648	credit	2024-06-16
80	80	5011223344556649	debit	2024-07-21
81	81	4122445566778850	debit	2024-08-06
82	82	4122445566778851	credit	2024-09-13
83	83	5122445566778852	credit	2024-10-02
84	84	5122445566778853	debit	2024-11-16
85	85	4233556677889954	debit	2024-12-21
86	86	4233556677889955	credit	2025-01-11
87	87	5233556677889956	debit	2025-02-19
88	88	5233556677889957	credit	2025-03-06
89	89	4344667788990058	debit	2025-04-23
90	90	4344667788990059	debit	2025-05-15
91	91	5344667788990060	credit	2025-07-01
92	92	5344667788990061	debit	2025-07-26
93	93	4455778899001162	credit	2025-08-12
94	94	4455778899001163	debit	2025-09-06
95	95	5455778899001164	credit	2025-10-20
96	96	5455778899001165	debit	2025-11-03
97	97	4566889900112266	debit	2025-12-15
98	98	4566889900112267	credit	2026-01-21
99	99	5566889900112268	debit	2026-03-01
100	100	5566889900112269	credit	2026-03-16
\.


--
-- Data for Name: bank_employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank_employee (employee_id, branch_id, employee_name, employee_position, employment_date) FROM stdin;
1	1	Jean de Dieu Mutangana	Managing Director	2015-03-12
2	1	Marie Claire Uwineza	Chief Operations Officer	2016-06-20
3	1	Fabrice Shema	Head of Corporate Banking	2017-01-15
4	1	Aline Umutoni	Senior Database Administrator	2018-09-05
5	1	Eric Kwizera	IT Security Specialist	2019-11-14
6	1	Divine Mutoniwase	Lead Treasury Officer	2017-05-22
7	2	Patrick Nshuti	Branch Manager	2016-02-10
8	2	Clarisse Murekatete	Credit Operations Supervisor	2018-04-18
9	2	Olivier Niyomugabo	Senior Relationship Manager	2019-07-29
10	2	Grace Ingabire	Customer Service Representative	2021-10-01
11	2	Christian Ishimwe	Main Vault Teller	2022-03-15
12	2	Liliane Uwera	Retail Credit Officer	2020-08-11
13	3	Bosco Mugisha	Branch Manager	2015-11-04
14	3	Sandrine Umuringa	Customer Experience Lead	2018-12-01
15	3	Cedric Habimana	Commercial Loan Officer	2019-04-23
16	3	Chantal Nyinawumuntu	Front Office Teller	2023-01-10
17	3	Thierry Rugamba	ATM Operations Technician	2021-05-19
18	4	Emmanuel Twagiramungu	Branch Manager	2014-08-25
19	4	Solange Uwamahoro	Assistant Branch Manager	2017-10-12
20	4	Jean Paul Ndayishimiye	SME Relationship Analyst	2020-02-14
21	4	Esperance Mukamana	Lead Cashier	2019-06-30
22	4	Placide Manzi	Customer Service Associate	2022-07-01
23	4	Diane Mukashyaka	Junior Micro-Credit Officer	2023-05-11
24	5	Vincent Gasana	Branch Manager	2016-09-18
25	5	Beata Mukandutiye	Operations Supervisor	2018-02-27
26	5	Charles Gakuba	Asset Financing Specialist	2019-10-05
27	5	Angelique Umwali	Vault Custodian	2020-11-12
28	5	Faustin Munyaneza	Retail Banking Teller	2023-08-24
29	6	Protais Ruvuyange	Branch Manager	2015-05-14
30	6	Claudine Uwimana	Customer Service Head	2019-01-22
31	6	Didier Mugenzi	Agricultural Loan Officer	2020-06-17
32	6	Josiane Kanyana	Universal Banker Teller	2022-11-05
33	7	Felicien Hakizimana	Branch Manager	2017-03-08
34	7	Ruth Mutoni	Credit Risk Analyst	2019-04-11
35	7	David Ndahimana	Corporate Relationship Executive	2021-02-18
36	7	Giselle Umugwaneza	Senior Teller	2022-09-01
37	8	Innocent Murwanashyaka	Branch Manager	2016-12-05
38	8	Annonciata Mukamurenzi	Operations Officer	2018-07-19
39	8	Richard Niza	Microfinance Loan Officer	2020-10-14
40	8	Henriette Umubyeyi	Bulk Cash Teller	2023-02-28
41	9	Alexis Ngabonziza	Branch Manager	2015-07-22
42	9	Peace Uwase	Customer Relations Officer	2019-08-31
43	9	Gilbert Mutabazi	Agribusiness Specialist	2021-05-14
44	9	Valerie Nyirahabimana	Front Counter Teller	2022-12-15
45	10	Justin Niyonisenga	Branch Manager	2018-01-10
46	10	 Consolee Mukasangwa	Branch Operations Lead	2019-11-03
47	10	Phocas Kayitare	SME Business Banker	2021-07-22
48	10	Yvette Tuganirimana	Retail Cashier Teller	2023-04-19
49	11	Appolinaire Mupenzi	Branch Manager	2016-04-02
50	11	Seraphine Mukamanzi	Customer Care Agent	2020-03-14
51	11	Francois Xavier Nsengiyumva	Mortgage Loan Officer	2021-09-11
52	11	Pascale Uwineza	Junior Teller	2024-01-15
53	12	Jean Damascene Nkurunziza	Branch Manager	2015-10-29
54	12	Evelyne Umutoniwase	Operations Supervisor	2018-05-12
55	12	Alphonse Munyentwali	Trade Finance Specialist	2020-11-20
56	12	Marie Josee Nyiranzeyimana	Vault Teller	2023-06-02
57	13	Theoneste Bigirimana	Branch Manager	2017-02-25
58	13	Florence Mujawamariya	Customer Experience Specialist	2019-09-14
59	13	Lambert Muhire	Consumer Credit Officer	2021-08-04
60	13	Denyse Uwamariya	Front Office Cashier	2023-11-18
61	14	Donat Nsanzimana	Branch Manager	2016-08-14
62	14	Goretti Mukamana	Operations Associate	2020-01-10
63	14	Jean Claude Bizimana	Microfinance Field Officer	2021-12-03
64	14	Regine Umunyana	Retail Operations Teller	2024-02-01
65	15	Anastase Twagirayezu	Branch Manager	2014-11-30
66	15	Speciose Nyirabagenzi	Customer Care Lead	2018-06-25
67	15	Arthur Rwigamba	Commercial Relationship Manager	2020-04-17
68	15	Claudette Mukamisha	Senior Cashier	2022-10-10
69	16	Augustin Nsabimana	Branch Manager	2017-06-14
70	16	Dorothee Uwimbabazi	Operations Control Officer	2019-10-22
71	16	Marc Nshimyumuremyi	SME Loan Underwriter	2022-01-19
72	16	Alice Iradukunda	Customer Service Desk	2023-07-14
73	17	Sylvestre Ndayisaba	Branch Manager	2016-01-20
74	17	Jeanne dArc Nyiramana	Customer Service Teller	2021-03-05
75	17	Fidele Nizeyimana	Credit Portfolio Manager	2019-05-12
76	18	Stanislas Habiyaremye	Branch Manager	2015-09-08
77	18	Jacqueline Mukandahiro	Operations Assistant	2020-04-24
78	18	Blaise Uwomukiza	Retail Banking Teller	2023-09-12
79	19	Telesphore Munyaneza	Branch Manager	2017-07-02
80	19	Clothilde Mukarugwiro	Customer Care Specialist	2021-08-19
81	19	Gervais Niyonsaba	Asset Recovery Officer	2020-02-11
82	20	Vianney Niyonteze	Branch Manager	2016-05-15
83	20	Verena Nyirabarame	Main Vault Cashier	2019-12-01
84	20	Moise Ishimwe	Digital Channels Ambassador	2022-04-14
85	21	Tharcisse Gashugi	Branch Manager	2015-12-10
86	21	Odette Nyiramongi	Customer Relations Executive	2018-11-15
87	21	Robert Cyiza	Agricultural Risk Evaluator	2021-06-20
88	22	Juvenal Rumiya	Branch Manager	2017-08-22
89	22	Soline Musabyimana	Operations Control Lead	2020-05-14
90	22	Jean de la Croix Nsengimana	Senior Teller	2023-01-08
91	23	Gualbert Habiyakare	Branch Manager	2016-03-30
92	23	Emeritha Nyirahabineza	Customer Desk Analyst	2021-09-02
93	23	Yves Ndacyayisenga	Micro-Credit Field Officer	2022-10-25
94	24	Dieudonne Munyentwali	Branch Manager	2014-05-19
95	24	Chantal Uwerawase	Head Teller Supervisor	2019-02-14
96	24	Alain Numa	High Net Worth Relationship Manager	2020-07-07
97	25	Zephirin Nshimyumukiza	Branch Manager	2017-11-01
98	25	Marie Gorette Kamanyana	Operations Desk Teller	2022-02-28
99	25	Emery Nsabimana	Customer Service Representative	2023-11-05
100	25	Fabrice Nsabimana	Customer Service Representative	2022-11-05
1601	1	Jean Paul Mutabaruka	Operations Officer	2026-01-10
1602	1	Diane Umutoniwase	Senior Teller	2026-01-12
\.


--
-- Data for Name: beneficiary; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.beneficiary (beneficiary_id, customer_id, beneficiary_name, beneficiary_account, registration_date) FROM stdin;
1	1	Solange Umutesi	EQB100293847	2021-03-15
2	2	Jean Claude Ndahimana	EQB209384756	2021-03-22
3	3	Marie Claire Mukamana	EQB302938475	2021-04-05
4	4	Emmanuel Gasana	EQB409283746	2021-04-18
5	5	Aline Uwase	EQB501928374	2021-05-12
6	6	Eric Mugisha	EQB603948576	2021-06-01
7	7	Divine Ingabire	EQB702938411	2021-06-25
8	8	Patrick Nshuti	EQB801928344	2021-07-14
9	9	Clarisse Uwineza	EQB905948372	2021-08-02
10	10	Olivier Niyomugabo	EQB104938271	2021-08-20
11	11	Grace Umutoni	EQB112938475	2021-09-05
12	12	Christian Ishimwe	EQB129384756	2021-10-12
13	13	Liliane Uwera	EQB139283746	2021-11-01
14	14	Bosco Mugisha	EQB141928374	2021-11-19
15	15	Sandrine Umuringa	EQB153948576	2021-12-15
16	16	Cedric Habimana	EQB162938411	2022-01-08
17	17	Chantal Nyinawumuntu	EQB171928344	2022-01-29
18	18	Thierry Rugamba	EQB185948372	2022-02-14
19	19	Emmanuel Twagiramungu	EQB194938271	2022-03-03
20	20	Solange Uwamahoro	EQB202938475	2022-03-25
21	21	Jean Paul Ndayishimiye	EQB219384756	2022-04-11
22	22	Esperance Mukamana	EQB229283746	2022-05-09
23	23	Placide Manzi	EQB231928374	2022-06-17
24	24	Diane Mukashyaka	EQB243948576	2022-07-02
25	25	Vincent Gasana	EQB252938411	2022-07-22
26	26	Beata Mukandutiye	EQB261928344	2022-08-14
27	27	Charles Gakuba	EQB275948372	2022-09-05
28	28	Angelique Umwali	EQB284938271	2022-10-12
29	29	Faustin Munyaneza	EQB292938475	2022-11-01
30	30	Protais Ruvuyange	EQB309384756	2022-11-19
31	31	Claudine Uwimana	EQB319283746	2022-12-15
32	32	Didier Mugenzi	EQB321928374	2023-01-08
33	33	Josiane Kanyana	EQB333948576	2023-01-29
34	34	Felicien Hakizimana	EQB342938411	2023-02-14
35	35	Ruth Mutoni	EQB351928344	2023-03-11
36	36	David Ndahimana	EQB365948372	2023-04-02
37	37	Giselle Umugwaneza	EQB374938271	2023-04-25
38	38	Innocent Murwanashyaka	EQB382938475	2023-05-18
39	39	Annonciata Mukamurenzi	EQB399384756	2023-06-09
40	40	Richard Niza	EQB409283746	2023-07-01
41	41	Henriette Umubyeyi	EQB411928374	2023-07-20
42	42	Alexis Ngabonziza	EQB423948576	2023-08-14
43	43	Peace Uwase	EQB432938411	2023-09-02
44	44	Gilbert Mutabazi	EQB441928344	2023-09-27
45	45	Valerie Nyirahabimana	EQB455948372	2023-10-15
46	46	Justin Niyonisenga	EQB464938271	2023-11-08
47	47	Consolee Mukasangwa	EQB472938475	2023-11-30
48	48	Phocas Kayitare	EQB489384756	2023-12-19
49	49	Yvette Tuganirimana	EQB499283746	2024-01-11
50	50	Appolinaire Mupenzi	EQB501928374	2024-02-05
51	51	Seraphine Mukamanzi	EQB513948576	2024-02-28
52	52	Francois Xavier Nsengiyumva	EQB522938411	2024-03-17
53	53	Pascale Uwineza	EQB531928344	2024-04-12
54	54	Jean Damascene Nkurunziza	EQB545948372	2024-05-01
55	55	Evelyne Umutoniwase	EQB554938271	2024-05-24
56	56	Alphonse Munyentwali	EQB562938475	2024-06-15
57	57	Marie Josee Nyiranzeyimana	EQB579384756	2024-07-09
58	58	Theoneste Bigirimana	EQB589283746	2024-08-02
59	59	Florence Mujawamariya	EQB591928374	2024-08-25
60	60	Lambert Muhire	EQB603948576	2024-09-14
61	61	Denyse Uwamariya	EQB612938411	2024-10-05
62	62	Donat Nsanzimana	EQB621928344	2024-11-01
63	63	Goretti Mukamana	EQB635948372	2024-11-23
64	64	Jean Claude Bizimana	EQB644938271	2024-12-12
65	65	Regine Umunyana	EQB652938475	2024-01-10
66	66	Anastase Twagirayezu	EQB669384756	2024-02-04
67	67	Speciose Nyirabagenzi	EQB679283746	2024-02-28
68	68	Arthur Rwigamba	EQB681928374	2024-03-19
69	69	Claudette Mukamisha	EQB693948576	2024-04-11
70	70	Augustin Nsabimana	EQB702938411	2024-05-02
71	71	Dorothee Uwimbabazi	EQB711928344	2024-05-25
72	72	Marc Nshimyumuremyi	EQB725948372	2024-06-14
73	73	Alice Iradukunda	EQB734938271	2024-07-08
74	74	Sylvestre Ndayisaba	EQB742938475	2024-08-01
75	75	Jeanne d'Arc Nyiramana	EQB759384756	2024-08-22
76	76	Fidele Nizeyimana	EQB769283746	2024-09-15
77	77	Stanislas Habiyaremye	EQB771928374	2024-10-10
78	78	Jacqueline Mukandahiro	EQB783948576	2024-11-03
79	79	Blaise Uwomukiza	EQB792938411	2024-11-27
80	80	Telesphore Munyaneza	EQB801928344	2024-12-18
81	81	Clothilde Mukarugwiro	EQB815948372	2025-01-12
82	82	Gervais Niyonsaba	EQB824938271	2025-02-05
83	83	Vianney Niyonteze	EQB832938475	2025-02-28
84	84	Verena Nyirabarame	EQB849384756	2025-03-22
85	85	Moise Ishimwe	EQB859283746	2025-04-15
86	86	Tharcisse Gashugi	EQB861928374	2025-05-09
87	87	Odette Nyiramongi	EQB873948576	2025-06-01
88	88	Robert Cyiza	EQB882938411	2025-06-25
89	89	Juvenal Rumiya	EQB891928344	2025-07-18
90	90	Soline Musabyimana	EQB905948372	2025-08-12
91	91	Jean de la Croix Nsengimana	EQB914938271	2025-09-05
92	92	Gualbert Habiyakare	EQB922938475	2025-10-01
93	93	Emeritha Nyirahabineza	EQB939384756	2025-10-24
94	94	Yves Ndacyayisenga	EQB949283746	2025-11-15
95	95	Dieudonne Munyentwali	EQB951928374	2025-12-10
96	96	Chantal Uwerawase	EQB963948576	2026-01-05
97	97	Alain Numa	EQB972938411	2026-02-01
98	98	Zephirin Nshimyumukiza	EQB981928344	2026-03-03
99	99	Marie Gorette Kamanyana	EQB995948372	2026-04-12
100	100	Emery Nsabimana	EQB100493827	2026-05-20
\.


--
-- Data for Name: branch_target; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.branch_target (target_id, branch_id, account_type_id, target_year, target_amount) FROM stdin;
1	1	1	2025	50000000.00
2	1	2	2025	75000000.00
3	1	3	2025	30000000.00
4	1	4	2025	20000000.00
5	2	1	2025	45000000.00
6	2	2	2025	60000000.00
7	2	3	2025	25000000.00
8	2	5	2025	15000000.00
9	3	1	2025	40000000.00
10	3	2	2025	55000000.00
11	3	4	2025	18000000.00
12	3	5	2025	12000000.00
13	4	1	2025	35000000.00
14	4	3	2025	20000000.00
15	4	4	2025	15000000.00
16	4	5	2025	10000000.00
17	5	1	2025	38000000.00
18	5	2	2025	50000000.00
19	5	3	2025	22000000.00
20	5	4	2025	12000000.00
21	6	2	2025	48000000.00
22	6	3	2025	25000000.00
23	6	4	2025	14000000.00
24	6	5	2025	11000000.00
25	7	1	2025	42000000.00
26	7	2	2025	52000000.00
27	7	3	2025	24000000.00
28	7	5	2025	13000000.00
29	8	1	2025	30000000.00
30	8	2	2025	40000000.00
31	8	4	2025	10000000.00
32	8	5	2025	8000000.00
33	9	1	2025	32000000.00
34	9	3	2025	18000000.00
35	9	4	2025	12000000.00
36	9	5	2025	9000000.00
37	10	1	2025	48000000.00
38	10	2	2025	65000000.00
39	10	3	2025	28000000.00
40	10	4	2025	18000000.00
41	11	2	2025	42000000.00
42	11	3	2025	20000000.00
43	11	4	2025	11000000.00
44	11	5	2025	7000000.00
45	12	1	2025	31000000.00
46	12	2	2025	45000000.00
47	12	3	2025	19000000.00
48	12	5	2025	8500000.00
49	13	1	2025	29000000.00
50	13	2	2025	38000000.00
51	1	1	2026	55000000.00
52	1	2	2026	80000000.00
53	1	3	2026	35000000.00
54	1	4	2026	25000000.00
55	2	1	2026	50000000.00
56	2	2	2026	65000000.00
57	2	3	2026	28000000.00
58	2	5	2026	18000000.00
59	3	1	2026	45000000.00
60	3	2	2026	60000000.00
61	3	4	2026	20000000.00
62	3	5	2026	15000000.00
63	4	1	2026	40000000.00
64	4	3	2026	24000000.00
65	4	4	2026	18000000.00
66	4	5	2026	12000000.00
67	14	1	2026	33000000.00
68	14	2	2026	42000000.00
69	14	3	2026	20000000.00
70	14	4	2026	10000000.00
71	15	1	2026	36000000.00
72	15	2	2026	48000000.00
73	15	3	2026	22000000.00
74	15	5	2026	11000000.00
75	16	1	2026	30000000.00
76	16	2	2026	40000000.00
77	16	4	2026	12000000.00
78	16	5	2026	9000000.00
79	17	2	2026	45000000.00
80	17	3	2026	21000000.00
81	17	4	2026	13000000.00
82	17	5	2026	10000000.00
83	18	1	2026	32000000.00
84	18	2	2026	41000000.00
85	18	3	2026	18000000.00
86	18	4	2026	9500000.00
87	19	1	2026	34000000.00
88	19	2	2026	44000000.00
89	19	3	2026	19000000.00
90	19	5	2026	10500000.00
91	20	1	2026	35000000.00
92	20	2	2026	46000000.00
93	20	4	2026	14000000.00
94	20	5	2026	11000000.00
95	21	1	2026	38000000.00
96	22	2	2026	47000000.00
97	23	3	2026	23000000.00
98	24	4	2026	15000000.00
99	25	5	2026	12000000.00
100	25	1	2026	40000000.00
\.


--
-- Data for Name: collateral; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.collateral (collateral_id, loan_id, collateral_type, collateral_value, registration_date) FROM stdin;
1	1	Vehicle	450000.00	2025-01-12
2	2	Real Estate	6000000.00	2025-01-15
3	3	Real Estate	2400000.00	2025-01-20
4	4	Equipment	900000.00	2025-01-28
5	5	Real Estate	25000000.00	2025-02-05
6	6	Vehicle	500000.00	2025-02-12
7	7	Real Estate	11000000.00	2025-02-25
8	8	Vehicle	1600000.00	2025-03-02
9	9	Equipment	1200000.00	2025-03-11
10	10	Real Estate	38000000.00	2025-03-20
11	11	Vehicle	700000.00	2025-03-29
12	12	Real Estate	7500000.00	2025-04-05
13	13	Real Estate	3100000.00	2025-04-18
14	14	Equipment	1000000.00	2025-04-26
15	15	Real Estate	18000000.00	2025-05-02
16	16	Vehicle	400000.00	2025-05-14
17	17	Real Estate	9500000.00	2025-05-25
18	18	Vehicle	1400000.00	2025-06-03
19	19	Equipment	1100000.00	2025-06-14
20	20	Real Estate	32000000.00	2025-06-25
21	21	Vehicle	550000.00	2025-07-02
22	22	Real Estate	8000000.00	2025-07-15
23	23	Real Estate	2600000.00	2025-07-29
24	24	Equipment	850000.00	2025-08-05
25	25	Real Estate	27000000.00	2025-08-18
26	26	Vehicle	600000.00	2025-08-28
27	27	Real Estate	10000000.00	2025-09-08
28	28	Vehicle	1800000.00	2025-09-18
29	29	Equipment	1300000.00	2025-09-28
30	30	Real Estate	42000000.00	2025-10-05
31	31	Vehicle	420000.00	2025-10-18
32	32	Real Estate	6800000.00	2025-10-29
33	33	Real Estate	2900000.00	2025-11-06
34	34	Equipment	950000.00	2025-11-18
35	35	Real Estate	16500000.00	2025-11-28
36	36	Vehicle	620000.00	2025-12-05
37	37	Real Estate	10500000.00	2025-12-16
38	38	Vehicle	1950000.00	2025-12-28
39	39	Equipment	1050000.00	2026-01-05
40	40	Real Estate	35000000.00	2026-01-15
41	41	Vehicle	680000.00	2026-01-26
42	42	Real Estate	8500000.00	2026-02-04
43	43	Real Estate	2750000.00	2026-02-15
44	44	Equipment	780000.00	2026-02-23
45	45	Real Estate	39000000.00	2026-03-02
46	46	Vehicle	490000.00	2026-03-11
47	47	Real Estate	12500000.00	2026-03-22
48	48	Vehicle	1750000.00	2026-04-01
49	49	Equipment	1400000.00	2026-04-10
50	50	Real Estate	31000000.00	2026-04-19
51	51	Vehicle	510000.00	2025-08-01
52	52	Real Estate	7200000.00	2025-08-12
53	53	Real Estate	2500000.00	2025-08-25
54	54	Equipment	880000.00	2025-09-04
55	55	Real Estate	24000000.00	2025-09-15
56	56	Vehicle	460000.00	2025-09-28
57	57	Real Estate	11500000.00	2025-10-09
58	58	Vehicle	1550000.00	2025-10-22
59	59	Equipment	1150000.00	2025-11-01
60	60	Real Estate	36000000.00	2025-11-12
61	61	Vehicle	720000.00	2025-11-25
62	62	Real Estate	8800000.00	2025-12-06
63	63	Real Estate	3300000.00	2025-12-18
64	64	Equipment	920000.00	2025-12-29
65	65	Real Estate	17000000.00	2026-01-10
66	66	Vehicle	390000.00	2026-01-22
67	67	Real Estate	9200000.00	2026-02-02
68	68	Vehicle	1500000.00	2026-02-14
69	69	Equipment	1250000.00	2026-02-25
70	70	Real Estate	34500000.00	2026-03-08
71	71	Vehicle	580000.00	2026-03-19
72	72	Real Estate	9900000.00	2026-03-31
73	73	Real Estate	2350000.00	2026-04-12
74	74	Equipment	820000.00	2025-07-10
75	75	Real Estate	26500000.00	2025-07-22
76	76	Vehicle	530000.00	2025-08-05
77	77	Real Estate	12000000.00	2025-08-19
78	78	Vehicle	1650000.00	2025-09-02
79	79	Equipment	1000000.00	2025-09-15
80	80	Real Estate	41000000.00	2025-10-01
81	81	Vehicle	410000.00	2025-10-15
82	82	Real Estate	7100000.00	2025-11-02
83	83	Real Estate	2800000.00	2025-11-15
84	84	Equipment	960000.00	2025-11-28
85	85	Real Estate	19000000.00	2025-12-12
86	86	Vehicle	610000.00	2025-12-24
87	87	Real Estate	10200000.00	2026-01-08
88	88	Vehicle	1850000.00	2026-01-20
89	89	Equipment	1220000.00	2026-02-02
90	90	Real Estate	29500000.00	2026-02-15
91	91	Vehicle	640000.00	2026-03-01
92	92	Real Estate	8250000.00	2026-03-14
93	93	Real Estate	2650000.00	2026-03-28
94	94	Equipment	890000.00	2026-04-11
95	95	Real Estate	40000000.00	2026-04-25
96	96	Vehicle	380000.00	2026-05-08
97	97	Real Estate	10800000.00	2026-01-05
98	98	Vehicle	1450000.00	2026-01-18
99	99	Equipment	1350000.00	2026-03-10
100	100	Real Estate	37500000.00	2026-03-25
1901	1901	Commercial Property Title Deed	8000000.00	2026-01-16
\.


--
-- Data for Name: currency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.currency (currency_id, currency_code, currency_name, exchange_rate, effective_date) FROM stdin;
1	RWF	Rwandan Franc	1.0000	2010-01-01
2	USD	United States Dollar	1315.5000	2026-01-01
3	EUR	Euro	1420.7500	2026-01-01
4	GBP	British Pound Sterling	1685.2000	2026-01-01
5	KES	Kenyan Shilling	10.2500	2026-01-01
6	UGX	Ugandan Shilling	0.3550	2026-01-01
7	TZS	Tanzanian Shilling	0.5050	2026-01-01
8	BIF	Burundian Franc	0.4600	2026-01-01
9	ZAR	South African Rand	72.4500	2026-01-01
10	AED	United Arab Emirates Dirham	358.1500	2026-01-01
11	CAD	Canadian Dollar	965.3000	2026-01-01
12	AUD	Australian Dollar	875.4000	2026-01-01
13	CHF	Swiss Franc	1460.8500	2026-01-01
14	JPY	Japanese Yen	8.4500	2026-01-01
15	CNY	Chinese Yuan	181.2500	2026-01-01
16	INR	Indian Rupee	15.8000	2026-01-01
17	SAR	Saudi Riyal	350.7000	2026-01-01
18	SGD	Singapore Dollar	975.1000	2026-01-01
19	HKD	Hong Kong Dollar	168.4000	2026-01-01
20	NZD	New Zealand Dollar	805.2000	2026-01-01
21	MYR	Malaysian Ringgit	280.4500	2026-01-01
22	THB	Thai Baht	36.1500	2026-01-01
23	IDR	Indonesian Rupiah	0.0810	2026-01-01
24	PHP	Philippine Peso	22.6500	2026-01-01
25	KRW	South Korean Won	0.9500	2026-01-01
26	TRY	Turkish Lira	40.3500	2026-01-01
27	RUB	Russian Ruble	14.7500	2026-01-01
28	BRL	Brazilian Real	242.1000	2026-01-01
29	MXN	Mexican Peso	73.8000	2026-01-01
30	ARS	Argentine Peso	1.4500	2026-01-01
31	COP	Colombian Peso	0.3100	2026-01-01
32	PEN	Peruvian Sol	352.5000	2026-01-01
33	CLP	Chilean Peso	1.3800	2026-01-01
34	NGN	Nigerian Naira	0.8800	2026-01-01
35	GHS	Ghanaian Cedi	88.5000	2026-01-01
36	EGP	Egyptian Pound	27.2000	2026-01-01
37	MAD	Moroccan Dirham	131.4000	2026-01-01
38	ZMW	Zambian Kwacha	50.8500	2026-01-01
39	MWK	Malawian Kwacha	0.7600	2026-01-01
40	MUR	Mauritian Rupee	28.4000	2026-01-01
41	SCR	Seychellois Rupee	96.5000	2026-01-01
42	MZN	Mozambican Metical	20.6000	2026-01-01
43	AOA	Angolan Kwanza	1.5500	2026-01-01
44	ETB	Ethiopian Birr	11.4000	2026-01-01
45	SDG	Sudanese Pound	2.1800	2026-01-01
46	TND	Tunisian Dinar	420.3000	2026-01-01
47	ILS	Israeli New Shekel	355.8000	2026-01-01
48	JOD	Jordanian Dinar	1855.4000	2026-01-01
49	LBP	Lebanese Pound	0.0145	2026-01-01
50	QAR	Qatari Riyal	361.2000	2026-01-01
51	OMR	Oman Rial	3416.8000	2026-01-01
52	BHD	Bahraini Dinar	3490.1500	2026-01-01
53	KWD	Kuwaiti Dinar	4285.5000	2026-01-01
54	PKR	Pakistani Rupee	4.7000	2026-01-01
55	BDT	Bangladeshi Taka	11.2000	2026-01-01
56	LKR	Sri Lankan Rupee	4.3500	2026-01-01
57	NPR	Nepalese Rupee	9.8500	2026-01-01
58	VND	Vietnamese Dong	0.0515	2026-01-01
59	TWD	New Taiwan Dollar	40.6000	2026-01-01
60	PLN	Polish Zloty	331.4500	2026-01-01
61	SEK	Swedish Krona	123.8000	2026-01-01
62	NOK	Norwegian Krone	121.4000	2026-01-01
63	DKK	Danish Krone	190.5000	2026-01-01
64	HUF	Hungarian Forint	3.6000	2026-01-01
65	CZK	Czech Koruna	56.4500	2026-01-01
66	RON	Romanian Leu	285.7000	2026-01-01
67	BGN	Bulgarian Lev	726.4000	2026-01-01
68	HRK	Croatian Kuna	188.5000	2026-01-01
69	UAH	Ukrainian Hryvnia	32.4000	2026-01-01
70	GEL	Georgian Lari	492.3000	2026-01-01
71	AMD	Armenian Dram	3.3800	2026-01-01
72	AZN	Azerbaijani Manat	773.8000	2026-01-01
73	KZT	Kazakhstani Tenge	2.9200	2026-01-01
74	UZS	Uzbekistani Som	0.1050	2026-01-01
75	TMT	Turkmenistani Manat	375.8000	2026-01-01
76	MNT	Mongolian Tugrik	0.3800	2026-01-01
77	LSL	Lesotho Loti	72.4500	2026-01-01
78	SZL	Swazi Lilangeni	72.4500	2026-01-01
79	BWP	Botswana Pula	96.8000	2026-01-01
80	NAD	Namibian Dollar	72.4500	2026-01-01
81	GMD	Gambian Dalasi	19.3500	2026-01-01
82	SLL	Sierra Leonean Leone	0.0580	2026-01-01
83	LRD	Liberian Dollar	6.8500	2026-01-01
84	GNF	Guinean Franc	0.1520	2026-01-01
85	CVE	Cape Verdean Escudo	12.8500	2026-01-01
86	STN	Sao Tome Dobra	57.9000	2026-01-01
87	MRU	Mauritanian Ouguiya	33.1500	2026-01-01
88	XOF	West African CFA Franc	2.1650	2026-01-01
89	XAF	Central African CFA Franc	2.1650	2026-01-01
90	XPF	CFP Franc	11.9000	2026-01-01
91	DJF	Djiboutian Franc	7.4000	2026-01-01
92	ERN	Eritrean Nakfa	87.7000	2026-01-01
93	SOS	Somali Shilling	2.3000	2026-01-01
94	KMF	Comorian Franc	2.8800	2026-01-01
95	RWA	Escrow Clearing Franc	1.0000	2026-01-01
96	RWB	Sacco Settlement Franc	1.0000	2026-01-01
97	RWC	Interbank Reserve Franc	1.0000	2026-01-01
98	RWD	Development Trust Franc	1.0000	2026-01-01
99	RWE	Treasury Managed Franc	1.0000	2026-01-01
100	CDF	Micro-Finance Pool Franc	1.0000	2026-01-01
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customer_id, national_id, customer_name, customer_type, registration_date) FROM stdin;
1	1199080012345678	Jean Claude Mugisha	Individual	2021-01-15
2	1199570023456781	Marie Claire Uwase	Individual	2021-01-20
3	1198880034567812	Emmanuel Nsabimana	Individual	2021-02-03
4	1199270045678123	Alice Ingabire	Individual	2021-02-17
5	1200080056781234	Patrick Niyomugabo	Individual	2021-03-12
6	1199470067812345	Divine Mutoni	Individual	2021-03-29
7	1198580078123456	Eric Kwizera	Individual	2021-04-05
8	1199170089123456	Grace Umutoni	Individual	2021-04-14
9	1198980091234567	Olivier Hakizimana	Individual	2021-05-22
10	1199670012345679	Chantal Nyinawumuntu	Individual	2021-06-01
11	4020300123456789	Inyange Industries Ltd	Company	2021-06-18
12	1198780123456780	Innocent Nshimyumuremyi	Individual	2021-07-04
13	1199370134567891	Solange Uwineza	Individual	2021-07-19
14	1199080145678912	Charles Munyaneza	Individual	2021-08-11
15	1199470156789123	Esperance Mukamana	Individual	2021-08-25
16	1198380167891234	Jean de Dieu Niyonisaba	Individual	2021-09-05
17	1199770178912345	Liliane Umutesi	Individual	2021-09-13
18	1199180189123457	Bosco Ruzindana	Individual	2021-10-09
19	1199570191234568	Angelique Mukamurenzi	Individual	2021-10-31
20	1198680112345670	Dieudonne Twagirimana	Individual	2021-11-12
21	4020300234567890	Bralirwa PLC	Company	2021-12-05
22	1199280234567891	Thierry Gasana	Individual	2021-12-19
23	1199670345678912	Sonia Uwera	Individual	2022-01-08
24	1198480456789123	Francois Xavier Habimana	Individual	2022-01-24
25	1199370567891234	Claudine Murekatete	Individual	2022-02-11
26	1200180678912345	David Nkurunziza	Individual	2022-02-28
27	1199570789123456	Sandrine Isimbi	Individual	2022-03-07
28	1198980891234567	Paul Kagame Nsengimana	Individual	2022-03-22
29	1199270912345678	Josiane Umwali	Individual	2022-04-15
30	1199080112345671	Richard Gakuba	Individual	2022-05-03
31	4020300345678901	Horizon Express Ltd	Company	2022-05-19
32	1199480223456782	Aimable Murenzi	Individual	2022-06-11
33	1199770334567893	Clementine Uwimana	Individual	2022-06-30
34	1198780445678914	Vincent Karangwa	Individual	2022-07-14
35	1199370556789125	Beata Mukasangwa	Individual	2022-08-02
36	1199180667891236	Alphonse Nteziryayo	Individual	2022-08-22
37	1199670778912347	Francine Uwamahoro	Individual	2022-09-09
38	1198580889123458	Theoneste Bizimana	Individual	2022-09-27
39	1199270991234569	Aline Mwiza	Individual	2022-10-13
40	1198880112345672	Justin Rugamba	Individual	2022-11-05
41	4020300445678902	Simbisa Brands Rwanda	Company	2022-11-20
42	1199580223456783	Pacifique Nishimwe	Individual	2022-12-08
43	1199870334567894	Yvonne Gaju	Individual	2022-12-22
44	1198680445678915	Aloys Ngabonziza	Individual	2023-01-11
45	1199270556789126	Denise Ujeneza	Individual	2023-01-29
46	1200280667891237	Christian Muhire	Individual	2023-02-14
47	1199470778912348	Annet Tumukunde	Individual	2023-03-05
48	1198980889123459	Gerard Kanamugire	Individual	2023-03-19
49	1199370991234560	Diane Keza	Individual	2023-04-12
50	1199180112345673	Prosper Mutabazi	Individual	2023-05-02
51	4020300556789013	Akarabo Souvenirs Ltd	Company	2023-05-25
52	1199680223456784	Felicien Munyeshyaka	Individual	2023-06-14
53	1199970334567895	Noella Uwera	Individual	2023-07-02
54	1198480445678916	Joseph Nsengiyumva	Individual	2023-07-18
55	1199170556789127	Honorine Umuhoza	Individual	2023-08-09
56	1200080667891238	Gilbert Nshimiye	Individual	2023-08-30
57	1199570778912349	Rebeka Nyiratunga	Individual	2023-09-15
58	1198780889123460	Dominique Savio Nsabimana	Individual	2023-10-04
59	1199370991234561	Esther Mutoniwase	Individual	2023-10-22
60	1199080112345674	Gervais Twagirayezu	Individual	2023-11-14
61	4020300667890124	Kigali Investment Company	Company	2023-12-01
62	1199780223456785	Alexandre Mbonimpa	Individual	2023-12-18
63	1200170334567896	Vanessa Teta	Individual	2024-01-10
64	1198880445678917	Fabien Mvuyekure	Individual	2024-01-26
65	1199470556789128	Clarisse Uwambaye	Individual	2024-02-14
66	1199280667891239	Egide Kayitare	Individual	2024-03-02
67	1199670778912350	Fiona Kamikazi	Individual	2024-03-19
68	1198380889123461	Augustin Ndagijimana	Individual	2024-04-05
69	1199070991234562	Kevine Uwase	Individual	2024-04-28
70	1198980112345675	Juvenal Habyarimana	Individual	2024-05-12
71	4020300778901235	Manumetal Ltd	Company	2024-05-30
72	1199480223456786	Serge Ndayishimiye	Individual	2024-06-15
73	1199870334567897	Ruth Gakire	Individual	2024-07-04
74	1198580445678918	Claude Ntezimana	Individual	2024-07-22
75	1199370556789129	Leila Umuhire	Individual	2024-08-11
76	1200380667891240	Marc Niyonsaba	Individual	2024-08-29
77	1199570778912351	Assumpta Mukandoli	Individual	2024-09-14
78	1198680889123462	Sylvestre Ngendahimana	Individual	2024-10-02
79	1199170991234563	Sifa Uwimana	Individual	2024-10-25
80	1199280112345676	Phocas Mutarambirwa	Individual	2024-11-11
81	4020300889012346	Skol Brewery Ltd Rwanda	Company	2024-12-03
82	1199680223456787	Regis Mugiraneza	Individual	2024-12-20
83	1200070334567898	Brenda Umutoniwase	Individual	2025-01-14
84	1198780445678919	Chrysostome Habineza	Individual	2025-02-02
85	1199470556789130	Pascale Uwera	Individual	2025-02-18
86	1199180667891241	Cedrick Nsengiyumva	Individual	2025-03-10
87	1199770778912352	Gabriella Akaliza	Individual	2025-03-27
88	1198280889123463	Michel Bizimungu	Individual	2025-04-14
89	1199370991234564	Peace Uwasingizwe	Individual	2025-05-02
90	1198980112345677	Valens Niyitegeka	Individual	2025-05-20
91	4020300990123457	Yego Moto Ltd	Company	2025-06-08
92	1199580223456788	Benjamin Bigirimana	Individual	2025-06-25
93	1199970334567899	Audrey Umurerwa	Individual	2025-07-12
94	1198680445678920	Anatole Rukundo	Individual	2025-07-30
95	1199270556789131	Gisele Uwineza	Individual	2025-08-18
96	1200280667891242	Olivier Nizeyimana	Individual	2025-09-05
97	1199470778912353	Ange Simone Uwase	Individual	2025-09-22
98	1198480889123464	Gaspard Karuranga	Individual	2025-10-14
99	1199070991234565	Solange Mutoni	Individual	2025-11-03
100	1199380112345678	Eric Rwigamba	Individual	2025-11-21
888	1199988887777666	John Deficit	Individual	2026-01-01
889	1199988887777555	Mary No-Deposits	Individual	2026-01-02
1601	1201611112222333	Test Customer 16	Individual	2026-01-01
1901	1201911112222333	Emmanuel Mugisha	Individual	2026-01-15
1902	1201944445555666	Sandrine Umwiza	Individual	2026-01-20
\.


--
-- Data for Name: customer_complaint; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer_complaint (complaint_id, customer_id, employee_id, complaint_date, complaint_status) FROM stdin;
1	1	4	2025-01-15	resolved
2	2	12	2025-01-18	closed
3	3	8	2025-01-22	resolved
4	4	\N	2025-02-05	open
5	5	19	2025-02-11	resolved
6	6	25	2025-02-20	closed
7	7	3	2025-03-01	in progress
8	8	14	2025-03-10	resolved
9	9	45	2025-03-15	resolved
10	10	22	2025-03-28	closed
11	11	\N	2025-04-02	open
12	12	55	2025-04-09	in progress
13	13	61	2025-04-14	resolved
14	14	7	2025-04-23	resolved
15	15	33	2025-05-02	closed
16	16	11	2025-05-12	resolved
17	17	68	2025-05-19	in progress
18	18	\N	2025-06-01	open
19	19	82	2025-06-07	resolved
20	20	90	2025-06-15	closed
21	21	16	2025-06-22	resolved
22	22	29	2025-07-04	resolved
23	23	37	2025-07-11	in progress
24	24	52	2025-07-18	closed
25	25	\N	2025-08-01	open
26	26	74	2025-08-10	resolved
27	27	85	2025-08-19	resolved
28	28	99	2025-08-25	closed
29	29	1	2025-09-02	in progress
30	30	13	2025-09-12	resolved
31	31	\N	2025-09-20	open
32	32	24	2025-10-03	resolved
33	33	41	2025-10-14	closed
34	34	48	2025-10-22	resolved
35	35	63	2025-11-02	in progress
36	36	72	2025-11-11	resolved
37	37	\N	2025-11-18	open
38	38	88	2025-11-29	closed
39	39	95	2025-12-05	resolved
40	40	2	2025-12-14	resolved
41	41	17	2025-12-23	in progress
42	42	\N	2026-01-04	open
43	43	30	2026-01-11	resolved
44	44	42	2026-01-19	closed
45	45	50	2026-01-26	resolved
46	46	59	2026-02-02	in progress
47	47	66	2026-02-10	resolved
48	48	\N	2026-02-17	open
49	49	79	2026-02-28	closed
50	50	91	2026-03-05	resolved
51	51	6	2026-03-12	resolved
52	52	21	2026-03-20	in progress
53	53	\N	2026-03-27	open
54	54	28	2026-04-03	resolved
55	55	36	2026-04-11	closed
56	56	44	2026-04-19	resolved
57	57	58	2026-04-25	in progress
58	58	69	2026-05-02	resolved
59	59	\N	2026-05-10	open
60	60	77	2026-05-17	closed
61	61	87	2026-05-24	resolved
62	62	96	2026-06-01	resolved
63	63	10	2026-06-08	in progress
64	64	\N	2026-06-15	open
65	65	20	2026-06-22	resolved
66	66	35	2026-06-29	closed
67	67	49	2026-07-02	resolved
68	68	57	2026-07-06	in progress
69	69	64	2026-07-11	resolved
70	70	\N	2026-07-15	open
71	71	78	2026-07-16	open
72	72	84	2026-07-17	in progress
73	73	93	2025-02-25	resolved
74	74	9	2025-03-18	closed
75	75	26	2025-04-12	resolved
76	76	\N	2025-05-05	open
77	77	38	2025-05-27	resolved
78	78	47	2025-06-19	closed
79	79	53	2025-07-08	in progress
80	80	65	2025-07-29	resolved
81	81	\N	2025-08-14	open
82	82	73	2025-09-05	resolved
83	83	86	2025-09-26	closed
84	84	92	2025-10-10	resolved
85	85	98	2025-10-31	in progress
86	86	11	2025-11-22	resolved
87	87	\N	2025-12-11	open
88	88	22	2026-01-03	closed
89	89	34	2026-01-24	resolved
90	90	43	2026-02-14	in progress
91	91	56	2026-03-08	resolved
92	92	\N	2026-03-29	open
93	93	76	2026-04-18	closed
94	94	15	2026-05-09	resolved
95	95	27	2026-05-30	in progress
96	96	39	2026-06-20	resolved
97	97	\N	2026-07-04	open
98	98	51	2026-07-12	in progress
99	99	60	2026-07-14	resolved
100	100	70	2026-07-15	open
\.


--
-- Data for Name: deposit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deposit (deposit_id, account_id, currency_id, deposit_date, deposit_amount) FROM stdin;
1	1	1	2024-01-15	500000.00
2	2	1	2024-01-20	125000.00
3	3	2	2024-01-22	1500.00
4	4	3	2024-02-01	4200.00
5	5	1	2024-02-14	2500000.00
6	6	1	2024-02-18	75000.00
7	7	1	2024-03-02	180000.00
8	8	2	2024-03-10	850.00
9	9	1	2024-03-15	340000.00
10	10	1	2024-03-29	620000.00
11	11	3	2024-04-02	1200.00
12	12	1	2024-04-12	95000.00
13	13	1	2024-04-25	1150000.00
14	14	2	2024-05-01	3100.00
15	15	1	2024-05-09	45000.00
16	16	1	2024-05-20	135000.00
17	17	1	2024-06-02	8500000.00
18	18	3	2024-06-11	6500.00
19	19	1	2024-06-24	220000.00
20	20	1	2024-07-01	310000.00
21	21	2	2024-07-15	2400.00
22	22	1	2024-07-22	78000.00
23	23	1	2024-08-05	1650000.00
24	24	1	2024-08-19	92000.00
25	25	3	2024-09-01	5000.00
26	26	1	2024-09-12	410000.00
27	27	1	2024-09-27	185000.00
28	28	2	2024-10-05	9200.00
29	29	1	2024-10-18	35000.00
30	30	1	2024-11-02	140000.00
31	31	1	2024-11-14	5200000.00
32	32	3	2024-12-01	7800.00
33	33	1	2024-12-15	230000.00
34	34	1	2024-12-28	470000.00
35	35	2	2025-01-08	15000.00
36	36	1	2025-01-19	88000.00
37	37	1	2025-02-02	1250000.00
38	38	1	2025-02-14	64000.00
39	39	3	2025-03-01	3300.00
40	40	1	2025-03-12	195000.00
41	41	1	2025-03-25	280000.00
42	42	2	2025-04-05	4600.00
43	43	1	2025-04-18	315000.00
44	44	1	2025-05-02	740000.00
45	45	1	2025-05-15	6200000.00
46	46	3	2025-05-29	8100.00
47	47	1	2025-06-11	145000.00
48	48	1	2025-06-23	210000.00
49	49	2	2025-07-04	5500.00
50	50	1	2025-07-18	85000.00
51	51	1	2025-08-01	1380000.00
52	52	1	2025-08-14	53000.00
53	53	3	2025-09-02	2900.00
54	54	1	2025-09-15	170000.00
55	55	1	2025-10-01	320000.00
56	56	2	2025-10-12	6800.00
57	57	1	2025-10-26	430000.00
58	58	1	2025-11-09	810000.00
59	59	1	2025-11-23	4900000.00
60	60	3	2025-12-05	9500.00
61	61	1	2025-12-19	160000.00
62	62	1	2026-01-04	290000.00
63	63	2	2026-01-15	11000.00
64	64	1	2026-01-28	72000.00
65	65	1	2026-02-10	1150000.00
66	66	1	2026-02-22	9600.00
67	67	3	2026-03-05	4100.00
68	68	1	2026-03-18	205000.00
69	69	1	2026-04-01	380000.00
70	70	2	2026-04-12	7200.00
71	71	1	2026-04-26	490000.00
72	72	1	2026-05-10	860000.00
73	73	1	2026-05-24	7100000.00
74	74	3	2026-06-05	12500.00
75	75	1	2026-06-18	125000.00
76	76	1	2026-07-02	240000.00
77	77	2	2026-07-14	3900.00
78	78	1	2026-07-17	68000.00
79	79	1	2024-06-15	55000.00
80	80	1	2024-07-20	142000.00
81	81	2	2024-08-05	2100.00
82	82	3	2024-09-12	4800.00
83	83	1	2024-10-01	980000.00
84	84	1	2024-11-15	73000.00
85	85	1	2024-12-20	190000.00
86	86	2	2025-01-10	4300.00
87	87	1	2025-02-18	310000.00
88	88	1	2025-03-05	540000.00
89	89	3	2025-04-22	1600.00
90	90	1	2025-05-14	110000.00
91	91	1	2025-06-30	1750000.00
92	92	2	2025-07-25	8600.00
93	93	1	2025-08-11	45000.00
94	94	1	2025-09-05	160000.00
95	95	1	2025-10-19	3900000.00
96	96	3	2025-11-02	5400.00
97	97	1	2025-12-14	215000.00
98	98	1	2026-01-20	420000.00
99	99	2	2026-02-28	14000.00
100	100	1	2026-03-15	89000.00
9991	1	1	2026-07-15	10000.00
9998	1	1	2026-07-18	5000.00
888	888	1	2026-01-15	10000.00
\.


--
-- Data for Name: fixed_deposit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fixed_deposit (fixed_deposit_id, account_id, currency_id, principal_amount, maturity_date) FROM stdin;
1	1	1	5000000.00	2026-12-15
2	2	2	12000.00	2027-01-20
3	3	3	10000.00	2027-03-15
4	4	1	2500000.00	2026-11-01
5	5	2	75000.00	2028-02-28
6	6	3	45000.00	2027-06-18
7	7	1	15000000.00	2029-03-05
8	8	2	250000.00	2030-05-20
9	9	3	180000.00	2027-09-12
10	10	1	8500000.00	2026-10-25
11	11	2	15000.00	2027-04-14
12	12	3	35000.00	2027-08-30
13	13	1	12000000.00	2028-11-19
14	14	2	95000.00	2029-01-15
15	15	3	60000.00	2027-12-05
16	16	1	3200000.00	2026-12-30
17	17	2	50000.00	2027-05-22
18	18	3	40000.00	2027-07-14
19	19	1	14500000.00	2031-02-10
20	20	2	300000.00	2030-08-18
21	21	1	6200000.00	2027-02-25
22	22	2	22000.00	2027-06-01
23	23	3	15000.00	2027-03-20
24	24	1	1800000.00	2026-11-15
25	25	2	85000.00	2028-07-09
26	26	3	55000.00	2027-10-22
27	27	1	22000000.00	2029-06-30
28	28	2	400000.00	2030-12-01
29	29	3	250000.00	2028-04-17
30	30	1	9800000.00	2027-01-05
31	31	2	18000.00	2027-05-10
32	32	3	28000.00	2027-09-24
33	33	1	10500000.00	2028-09-14
34	34	2	110000.00	2029-04-02
35	35	3	70000.00	2028-01-20
36	36	1	4100000.00	2026-12-08
37	37	2	65000.00	2027-07-07
38	38	3	32000.00	2027-08-19
39	39	1	17500000.00	2031-05-15
40	40	2	550000.00	2030-10-26
41	41	1	7100000.00	2027-03-11
42	42	2	31000.00	2027-06-15
43	43	3	19000.00	2027-04-03
44	44	1	2900000.00	2026-11-28
45	45	2	105000.00	2028-09-30
46	46	3	68000.00	2027-11-14
47	47	1	26000000.00	2029-12-18
48	48	2	650000.00	2031-01-22
49	49	3	320000.00	2028-05-09
50	50	1	11000000.00	2027-02-02
51	51	2	24000.00	2027-08-12
52	52	3	39000.00	2027-11-05
53	53	1	13000000.00	2028-12-23
54	54	2	135000.00	2029-07-19
55	55	3	82000.00	2028-03-14
56	56	1	4800000.00	2026-12-21
57	57	2	80000.00	2027-09-02
58	58	3	42000.00	2027-10-08
59	59	1	19000000.00	2031-07-01
60	60	2	750000.00	2030-11-15
61	61	1	8200000.00	2027-04-19
62	62	2	42000.00	2027-07-20
63	63	3	23000.00	2027-05-11
64	64	1	3400000.00	2026-12-05
65	65	2	125000.00	2028-11-02
66	66	3	79000.00	2027-12-19
67	67	1	31000000.00	2030-02-28
68	68	2	850000.00	2031-03-10
69	69	3	410000.00	2028-08-25
70	70	1	12500000.00	2027-03-01
71	71	2	29000.00	2027-09-18
72	72	3	46000.00	2027-12-12
73	73	1	15500000.00	2029-02-14
74	74	2	160000.00	2029-10-05
75	75	3	95000.00	2028-05-20
76	76	1	5200000.00	2027-01-11
77	77	2	90000.00	2027-10-14
78	78	3	48000.00	2027-11-29
79	79	1	21500000.00	2031-06-10
80	80	2	950000.00	2031-04-05
81	81	1	9100000.00	2027-05-28
82	82	2	53000.00	2027-08-22
83	83	3	27000.00	2027-06-19
84	84	1	3900000.00	2026-12-14
85	85	2	145000.00	2028-12-12
86	86	3	88000.00	2028-02-04
87	87	1	38000000.00	2030-05-18
88	88	2	1100000.00	2031-05-25
89	89	3	520000.00	2028-11-30
90	90	1	14000000.00	2027-04-02
91	91	2	37000.00	2027-10-01
92	92	3	51000.00	2028-01-10
93	93	1	18500000.00	2029-04-26
94	94	2	190000.00	2029-12-03
95	95	3	110000.00	2028-07-15
96	96	1	5800000.00	2027-02-18
97	97	2	98000.00	2027-11-11
98	98	3	54000.00	2027-12-22
99	99	1	24000000.00	2031-08-01
100	100	2	1250000.00	2031-06-19
\.


--
-- Data for Name: guarantor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.guarantor (guarantor_id, loan_id, guarantor_name, guarantor_phone, guaranteed_amount) FROM stdin;
1	1	Jean Paul Nkurunziza	+250788123456	150000.00
2	2	Marie Claire Uwineza	+250788234567	2000000.00
3	3	David Mugisha	+250788345678	800000.00
4	4	Alice Umutoni	+250788456789	300000.00
5	5	Eric Kwizera	+250788567890	10000000.00
6	6	Grace Mutoni	+250788678901	150000.00
7	7	Emmanuel Gasana	+250788789012	4000000.00
8	8	Chantal Nyinawumuntu	+250788890123	500000.00
9	9	Olivier Niyonzima	+250788901234	400000.00
10	10	Sandrine Uwera	+250788012345	15000000.00
11	11	Patrick Habimana	+250783123456	200000.00
12	12	Liliane Mukamana	+250783234567	2500000.00
13	13	Innocent Twagiramungu	+250783345678	1000000.00
14	14	Divine Uwimana	+250783456789	350000.00
15	15	Charles Murenzi	+250783567890	6000000.00
16	16	Solange Ingabire	+250783678901	100000.00
17	17	Bosco Nsengiyumva	+250783789012	3500000.00
18	18	Claudine Mukamurenzi	+250783890123	450000.00
19	19	Justin Hakizimana	+250783901234	400000.00
20	20	Angelique Umulisa	+250783012345	12000000.00
21	21	Alain Nshuti	+250785123456	150000.00
22	22	Florence Uwimbabazi	+250785234567	2600000.00
23	23	Vincent Karekezi	+250785345678	750000.00
24	24	Beata Mukandahiro	+250785456789	250000.00
25	25	Dieudonne Ndahimana	+250785567890	9000000.00
26	26	Josiane Kanyange	+250785678901	180000.00
27	27	Theoneste Bizimana	+250785789012	3200000.00
28	28	Aline Mutegwaraba	+250785890123	600000.00
29	29	Jean de Dieu Mutsinzi	+250785901234	380000.00
30	30	Esperance Nyirahabimana	+250785012345	16000000.00
31	31	Marc Rwigamba	+250786123456	120000.00
32	32	Charlotte Gakire	+250786234567	2200000.00
33	33	Fabrice Shema	+250786345678	950000.00
34	34	Yvonne Umuhoza	+250786456789	280000.00
35	35	Richard Musinguzi	+250786567890	5500000.00
36	36	Diane Ishimwe	+250786678901	200000.00
37	37	Felicien Munyaneza	+250786789012	3400000.00
38	38	Nathalie Mukashyaka	+250786890123	650000.00
39	39	Gilbert Nsabimana	+250786901234	300000.00
40	40	Valerie Mukasangwa	+250786012345	11000000.00
41	41	Thierry Kayitare	+250787123456	220000.00
42	42	Seraphine Mukamana	+250787234567	2800000.00
43	43	Sylvestre Havugimana	+250787345678	850000.00
44	44	Clarisse Uwineza	+250787456789	200000.00
45	45	Augustin Ngabonziza	+250787567890	14000000.00
46	46	Regine Umutoniwase	+250787678901	130000.00
47	47	Dominique Nizeyimana	+250787789012	4200000.00
48	48	Sonia Uwimana	+250787890123	550000.00
49	49	Alexandre Manzi	+250787901234	420000.00
50	50	Henriette Mukamisha	+250787012345	10500000.00
51	51	Claude Nzabanita	+250782123456	160000.00
52	52	Jeanne dArc Umubyeyi	+250782234567	2400000.00
53	53	Robert Gashumba	+250782345678	820000.00
54	54	Marie Therese Nyiranzeyimana	+250782456789	310000.00
55	55	Simon Bizimungu	+250782567890	7800000.00
56	56	Louise Keza	+250782678901	140000.00
57	57	Elias Mbaguta	+250782789012	3900000.00
58	58	Aisha Tumukunde	+250782890123	620000.00
59	59	Daniel Ruterana	+250782901234	360000.00
60	60	Fiona Gatesi	+250782012345	13500000.00
61	61	Jules Musoni	+250789123456	250000.00
62	62	Pascaline Uwamahoro	+250789234567	2900000.00
63	63	Canisius Nsanzimana	+250789345678	1100000.00
64	64	Rehema Uwera	+250789456789	240000.00
65	65	Gervais Twagirayezu	+250789567890	5800000.00
66	66	Consolee Mukanyandwi	+250789678901	90000.00
67	67	Protais Murenzi	+250789789012	3100000.00
68	68	Peace Mutoniwase	+250789890123	500000.00
69	69	Phocas Ndayisaba	+250789901234	440000.00
70	70	Gisele Umutesi	+250789012345	12500000.00
71	71	Andre Hitimana	+250781123456	190000.00
72	72	Emilienne Nyirabaziga	+250781234567	3300000.00
73	73	Jean Claude Ndayisenga	+250781345678	780000.00
74	74	Assumpta Mukamana	+250781456789	330000.00
75	75	Christopher Nkusi	+250781567890	8500000.00
76	76	Liliane Mugorewera	+250781678901	150000.00
77	77	François Xavier Habineza	+250781789012	4100000.00
78	78	Betty Mutesi	+250781890123	590000.00
79	79	Theophile Nsengimana	+250781901234	270000.00
80	80	Denise Uwimbabazi	+250781012345	15500000.00
81	81	Evariste Ngendahimana	+250784123456	110000.00
82	82	Soline Nyirahafashimana	+250784234567	2300000.00
83	83	Athanase Munyentwali	+250784345678	1050000.00
84	84	Vestine Mukamudenge	+250784456789	320000.00
85	85	Ignace Gasasira	+250784567890	6500000.00
86	86	Honorine Iradukunda	+250784678901	180000.00
87	87	Adolphe Kalisa	+250784789012	3600000.00
88	88	Jackline Umunyana	+250784890123	680000.00
89	89	Moise Ndungutse	+250784901234	390000.00
90	90	Venantie Mukarugwiza	+250784012345	9500000.00
91	91	Damascene Niyomugabo	+250731123456	210000.00
92	92	Angelique Mukansanga	+250731234567	3000000.00
93	93	Eugene Hakizimana	+250731345678	920000.00
94	94	Priscille Uwamariya	+250731456789	260000.00
95	95	Lambert Ntaganda	+250731567890	13000000.00
96	96	Odette Nyiransabimana	+250731678901	110000.00
97	97	Pauline Umutoni	+250731789012	3700000.00
98	98	Jean Bosco Nshimiyimana	+250731890123	530000.00
99	99	Agnes Mukandutiye	+250731901234	450000.00
100	100	Leonard Muhire	+250731012345	12000000.00
1901	1901	Jean Paul Gasana	0788123456	2500000.00
\.


--
-- Data for Name: insurance_policy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insurance_policy (policy_id, customer_id, loan_id, policy_type, premium_amount) FROM stdin;
1	1	1	Loan Protection	1500.00
2	2	2	Property Insurance	25000.00
3	3	3	Life Insurance	8500.00
4	4	\N	Health Insurance	12000.00
5	5	5	Commercial Property	85000.00
6	6	6	Loan Protection	1200.00
7	7	7	Property Insurance	40000.00
8	8	8	Motor Insurance	18000.00
9	9	9	Equipment Insurance	14000.00
10	10	10	Commercial Property	150000.00
11	11	11	Loan Protection	1800.00
12	12	12	Property Insurance	32000.00
13	13	13	Life Insurance	11000.00
14	14	\N	Health Insurance	9500.00
15	15	15	Commercial Property	75000.00
16	16	16	Loan Protection	900.00
17	17	17	Property Insurance	38000.00
18	18	18	Motor Insurance	16500.00
19	19	19	Equipment Insurance	12500.00
20	20	20	Commercial Property	130000.00
21	21	21	Loan Protection	1400.00
22	22	22	Property Insurance	28000.00
23	23	23	Life Insurance	9000.00
24	24	\N	Health Insurance	15000.00
25	25	25	Commercial Property	95000.00
26	26	26	Loan Protection	1600.00
27	27	27	Property Insurance	35000.00
28	28	28	Motor Insurance	21000.00
29	29	29	Equipment Insurance	15500.00
30	30	30	Commercial Property	180000.00
31	31	31	Loan Protection	1100.00
32	32	32	Property Insurance	27000.00
33	33	33	Life Insurance	10500.00
34	34	\N	Health Insurance	11000.00
35	35	35	Commercial Property	68000.00
36	36	36	Loan Protection	1350.00
37	37	37	Property Insurance	39000.00
38	38	38	Motor Insurance	19500.00
39	39	39	Equipment Insurance	11800.00
40	40	40	Commercial Property	145000.00
41	41	41	Loan Protection	2200.00
42	42	42	Property Insurance	31000.00
43	43	43	Life Insurance	9800.00
44	44	\N	Health Insurance	13500.00
45	45	45	Commercial Property	160000.00
46	46	46	Loan Protection	1250.00
47	47	47	Property Insurance	42000.00
48	48	48	Motor Insurance	17000.00
49	49	49	Equipment Insurance	16000.00
50	50	50	Commercial Property	120000.00
51	51	51	Loan Protection	1750.00
52	52	52	Property Insurance	29000.00
53	53	53	Life Insurance	8800.00
54	54	\N	Health Insurance	10000.00
55	55	55	Commercial Property	82000.00
56	56	56	Loan Protection	1050.00
57	57	57	Property Insurance	36000.00
58	58	58	Motor Insurance	15000.00
59	59	59	Equipment Insurance	13000.00
60	60	60	Commercial Property	140000.00
61	61	61	Loan Protection	2400.00
62	62	62	Property Insurance	34000.00
63	63	63	Life Insurance	12000.00
64	64	\N	Health Insurance	16000.00
65	65	65	Commercial Property	72000.00
66	66	66	Loan Protection	850.00
67	67	67	Property Insurance	33000.00
68	68	68	Motor Insurance	18500.00
69	69	69	Equipment Insurance	14500.00
70	70	70	Commercial Property	135000.00
71	71	71	Loan Protection	1900.00
72	72	72	Property Insurance	37000.00
73	73	73	Life Insurance	9200.00
74	74	\N	Health Insurance	12500.00
75	75	75	Commercial Property	90000.00
76	76	76	Loan Protection	1450.00
77	77	77	Property Insurance	41000.00
78	78	78	Motor Insurance	20000.00
79	79	79	Equipment Insurance	11000.00
80	80	80	Commercial Property	175000.00
81	81	81	Loan Protection	1300.00
82	82	82	Property Insurance	26000.00
83	83	83	Life Insurance	11500.00
84	84	\N	Health Insurance	14000.00
85	85	85	Commercial Property	78000.00
86	86	86	Loan Protection	1650.00
87	87	87	Property Insurance	38500.00
88	88	88	Motor Insurance	22000.00
89	89	89	Equipment Insurance	15000.00
90	90	90	Commercial Property	115000.00
91	91	91	Loan Protection	2100.00
92	92	92	Property Insurance	30500.00
93	93	93	Life Insurance	10000.00
94	94	\N	Health Insurance	10500.00
95	95	95	Commercial Property	155000.00
96	96	96	Loan Protection	950.00
97	97	97	Property Insurance	43000.00
98	98	98	Motor Insurance	16000.00
99	99	99	Equipment Insurance	13800.00
100	100	100	Commercial Property	125000.00
1901	1901	1901	Credit Life Protection	120000.00
\.


--
-- Data for Name: loan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loan (loan_id, customer_id, loan_type_id, employee_id, loan_amount) FROM stdin;
1	1	1	5	2500000.00
2	2	2	12	45000000.00
3	3	3	18	12000000.00
4	4	4	22	3500000.00
5	5	5	7	150000000.00
6	6	1	14	1800000.00
7	7	2	29	60000000.00
8	8	3	31	8500000.00
9	9	4	3	5000000.00
10	10	5	45	220000000.00
11	11	1	52	3000000.00
12	12	2	61	38000000.00
13	13	3	11	15000000.00
14	14	4	25	4200000.00
15	15	5	68	95000000.00
16	16	1	74	1200000.00
17	17	2	82	55000000.00
18	18	3	90	7000000.00
19	19	4	1	6000000.00
20	20	5	19	180000000.00
21	21	1	33	2000000.00
22	22	2	41	40000000.00
23	23	3	55	11000000.00
24	24	4	63	3000000.00
25	25	5	72	130000000.00
26	26	1	88	2200000.00
27	27	2	95	48000000.00
28	28	3	4	9000000.00
29	29	4	16	5500000.00
30	30	5	23	250000000.00
31	31	1	37	1500000.00
32	32	2	48	35000000.00
33	33	3	50	14000000.00
34	34	4	66	3800000.00
35	35	5	79	80000000.00
36	36	1	85	2800000.00
37	37	2	99	52000000.00
38	38	3	8	10500000.00
39	39	4	21	4800000.00
40	40	5	30	160000000.00
41	41	1	42	3200000.00
42	42	2	59	42000000.00
43	43	3	67	13500000.00
44	44	4	71	2900000.00
45	45	5	83	210000000.00
46	46	1	91	1700000.00
47	47	2	6	65000000.00
48	48	3	15	8000000.00
49	49	4	27	6500000.00
50	50	5	39	145000000.00
51	51	1	51	2400000.00
52	52	2	60	39000000.00
53	53	3	70	12500000.00
54	54	4	80	4100000.00
55	55	5	89	115000000.00
56	56	1	100	1900000.00
57	57	2	13	58000000.00
58	58	3	24	9500000.00
59	59	4	32	5200000.00
60	60	5	46	195000000.00
61	61	1	54	3500000.00
62	62	2	62	44000000.00
63	63	3	75	16000000.00
64	64	4	81	3300000.00
65	65	5	94	85000000.00
66	66	1	2	1100000.00
67	67	2	17	47000000.00
68	68	3	28	7500000.00
69	69	4	36	5900000.00
70	70	5	44	175000000.00
71	71	1	58	2700000.00
72	72	2	69	50000000.00
73	73	3	77	11800000.00
74	74	4	87	4600000.00
75	75	5	96	125000000.00
76	76	1	10	2100000.00
77	77	2	20	62000000.00
78	78	3	35	8800000.00
79	79	4	49	3700000.00
80	80	5	57	230000000.00
81	81	1	64	1600000.00
82	82	2	78	36000000.00
83	83	3	84	15500000.00
84	84	4	93	4900000.00
85	85	5	9	90000000.00
86	86	1	26	2600000.00
87	87	2	38	51000000.00
88	88	3	47	10200000.00
89	89	4	53	5600000.00
90	90	5	65	135000000.00
91	91	1	73	3100000.00
92	92	2	86	46000000.00
93	93	3	92	14200000.00
94	94	4	98	3400000.00
95	95	5	11	205000000.00
96	96	1	22	1300000.00
97	97	2	34	53000000.00
98	98	3	43	8200000.00
99	99	4	56	6100000.00
100	100	5	76	185000000.00
1601	1601	1	1601	2500000.00
1901	1901	1	1	5000000.00
1902	1902	1	1	1000000.00
\.


--
-- Data for Name: loan_repayment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loan_repayment (repayment_id, loan_id, account_id, repayment_date, repayment_amount) FROM stdin;
1	1	1	2025-02-15	50000.00
2	2	2	2025-02-20	750000.00
3	3	3	2025-02-25	250000.00
4	4	4	2025-03-02	85000.00
5	5	5	2025-03-15	3000000.00
6	6	6	2025-03-19	45000.00
7	7	7	2025-04-03	1200000.00
8	8	8	2025-04-11	180000.00
9	9	9	2025-04-16	110000.00
10	10	10	2025-04-30	4500000.00
11	11	11	2025-05-03	65000.00
12	12	12	2025-05-13	800000.00
13	13	13	2025-05-26	320000.00
14	14	14	2025-06-02	90000.00
15	15	15	2025-06-10	1900000.00
16	16	16	2025-06-21	30000.00
17	17	17	2025-07-03	1150000.00
18	18	18	2025-07-12	150000.00
19	19	19	2025-07-25	125000.00
20	20	20	2025-08-02	3800000.00
21	21	21	2025-08-16	48000.00
22	22	22	2025-08-23	820000.00
23	23	23	2025-09-06	230000.00
24	24	24	2025-09-20	68000.00
25	25	25	2025-10-02	2700000.00
26	26	26	2025-10-13	52000.00
27	27	27	2025-10-28	980000.00
28	28	28	2025-11-06	195000.00
29	29	29	2025-11-19	120000.00
30	30	30	2025-12-03	5200000.00
31	31	31	2025-12-15	35000.00
32	32	32	2026-01-02	720000.00
33	33	33	2026-01-16	290000.00
34	34	34	2026-01-29	80000.00
35	35	35	2026-02-09	1650000.00
36	36	36	2026-02-20	60000.00
37	37	37	2026-03-03	1100000.00
38	38	38	2026-03-15	220000.00
39	39	39	2026-03-26	105000.00
40	40	40	2026-04-06	3300000.00
41	41	41	2026-04-19	70000.00
42	42	42	2026-05-03	880000.00
43	43	43	2026-05-16	285000.00
44	44	44	2026-05-30	62000.00
45	45	45	2026-06-12	4200000.00
46	46	46	2026-06-24	38000.00
47	47	47	2026-07-05	1350000.00
48	48	48	2026-07-15	170000.00
49	49	49	2025-08-10	130000.00
50	50	50	2025-08-25	3100000.00
51	51	51	2025-09-05	55000.00
52	52	52	2025-09-18	790000.00
53	53	53	2025-10-01	260000.00
54	54	54	2025-10-15	92000.00
55	55	55	2025-11-02	2400000.00
56	56	56	2025-11-12	42000.00
57	57	57	2025-12-01	1220000.00
58	58	58	2025-12-14	210000.00
59	59	59	2026-01-05	115000.00
60	60	60	2026-01-19	4100000.00
61	61	61	2026-02-02	78000.00
62	62	62	2026-02-16	910000.00
63	63	63	2026-03-01	340000.00
64	64	64	2026-03-14	72000.00
65	65	65	2026-04-02	1800000.00
66	66	66	2026-04-15	25000.00
67	67	67	2026-05-01	990000.00
68	68	68	2026-05-12	160000.00
69	69	69	2026-05-28	135000.00
70	70	70	2026-06-10	3700000.00
71	71	71	2026-06-25	60000.00
72	72	72	2026-07-08	1050000.00
73	73	73	2026-07-16	245000.00
74	74	74	2025-07-20	98000.00
75	75	75	2025-08-05	2600000.00
76	76	76	2025-08-22	46000.00
77	77	77	2025-09-11	1300000.00
78	78	78	2025-09-28	185000.00
79	79	79	2025-10-12	88000.00
80	80	80	2025-10-30	4900000.00
81	81	81	2025-11-15	38000.00
82	82	82	2025-12-02	740000.00
83	83	83	2025-12-19	310000.00
84	84	84	2026-01-08	102000.00
85	85	85	2026-01-26	1950000.00
86	86	86	2026-02-11	58000.00
87	87	87	2026-03-02	1080000.00
88	88	88	2026-03-18	215000.00
89	89	89	2026-04-05	122000.00
90	90	90	2026-04-22	2800000.00
91	91	91	2026-05-10	64000.00
92	92	92	2026-05-27	950000.00
93	93	93	2026-06-12	305000.00
94	94	94	2026-06-29	76000.00
95	95	95	2026-07-14	4400000.00
96	96	96	2026-07-16	28000.00
97	97	97	2026-01-15	1100000.00
98	98	98	2026-02-24	175000.00
99	99	99	2026-04-01	140000.00
100	100	100	2026-04-20	3900000.00
1901	1901	1	2026-03-01	500000.00
1902	1901	1	2026-04-01	500000.00
1903	1901	1	2026-05-01	500000.00
1904	1902	1	2026-03-15	1000000.00
\.


--
-- Data for Name: loan_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loan_type (loan_type_id, loan_type_name, interest_rate, maximum_period_months, effective_date) FROM stdin;
1	Personal unsecured Consumer Loan	16.50	60	2026-01-01
2	Salary Advance Premium Facility	18.00	1	2026-01-01
3	Residential Mortgage Fixed Prime	14.25	240	2026-01-01
4	Commercial Real Estate Development	13.50	180	2026-01-01
5	SME Working Capital Line of Credit	15.00	36	2026-01-01
6	Asset Financing Motor Vehicle New	14.00	60	2026-01-01
7	Asset Financing Motor Vehicle Used	16.50	48	2026-01-01
8	Agricultural Crop Production Seasonal	11.50	12	2026-01-01
9	Agribusiness Equipment Lease Term	12.00	84	2026-01-01
10	Microfinance Group Guaranteed Loan	22.00	24	2026-01-01
11	Corporate Term Loan Floating Tier-1	12.50	120	2026-01-01
12	Overdraft Facility Executive Managed	19.50	12	2026-01-01
13	Education Tuition Financing Direct	10.00	48	2026-01-01
14	Emergency Medical Expense Advance	15.00	12	2026-01-01
15	Green Energy Solar Installation Loan	9.50	72	2026-01-01
16	Biashara Growth Venture Term Facility	17.00	36	2026-01-01
17	Executive Asset Backed Platinum Line	11.00	120	2026-01-01
18	Staff Asset Purchase Scheme Fixed	5.00	180	2026-01-01
19	Staff Personal Welfare Facility	4.50	60	2026-01-01
20	Government Backed Youth Enterprise	8.00	48	2026-01-01
21	Women Business Empowerment Fund	8.50	36	2026-01-01
22	Retail Secured Cash Backed Loan	3.00	60	2026-01-01
23	Structured Trade Commodity Finance	13.80	6	2026-01-01
24	Invoice Discounting Working Capital	16.00	3	2026-01-01
25	Local Purchase Order Financing LPO	17.50	6	2026-01-01
26	Contract Financing Milestone Facility	16.80	12	2026-01-01
27	Import Logistics & Clearance Term	15.50	9	2026-01-01
28	Export Pre-Shipment Letter Credit	11.00	6	2026-01-01
29	Insurance Premium Financing IPF	14.50	10	2026-01-01
30	Plot Purchase Property Development	16.00	120	2026-01-01
31	Construction Renovation Top-Up Loan	15.00	84	2026-01-01
32	Industrial Machinery Capital Lease	12.50	96	2026-01-01
33	Heavy Commercial Vehicle Financing	13.50	72	2026-01-01
34	Poultry & Livestock Farming Venture	12.00	24	2026-01-01
35	Dairy Infrastructure Development Term	11.00	60	2026-01-01
36	Tea & Coffee Smallholder Fertilizer	9.00	12	2026-01-01
37	Horticulture Export Value Chain Fund	10.50	36	2026-01-01
38	E-Mobility Electric Motorcycle Lease	13.00	24	2026-01-01
39	Tech Start-up Runway Seed Loan	18.50	24	2026-01-01
40	School Infrastructure Enhancement Loan	12.50	120	2026-01-01
41	Hospital Equipment Modernization Fund	11.50	140	2026-01-01
42	Pharmacy Inventory Distribution Credit	15.00	12	2026-01-01
43	Hotel & Hospitality Refurbishment	14.00	84	2026-01-01
44	Eco-Tourism Lodge Sustainable Term	12.50	120	2026-01-01
45	Digital Merchant Instant Mobile Loan	24.00	3	2026-01-01
46	E-Commerce Micro Inventory Advance	21.00	6	2026-01-01
47	Consumer Electronics Smart Purchase	19.00	12	2026-01-01
48	Home Appliance Check-Off Installment	17.50	24	2026-01-01
49	Chama Investment Group Asset Purchase	14.50	60	2026-01-01
50	SACCO Liquidity Support Term Line	10.50	48	2026-01-01
51	Micro-Retailer Kiosk Stock Top-up	26.00	6	2026-01-01
52	Boda Boda Transport Purchase Plan	20.00	18	2026-01-01
53	Artisan & Handicraft Export Facility	13.00	18	2026-01-01
54	Renewable Energy Off-Grid Community	8.50	180	2026-01-01
55	Water & Sanitation Facility Clean-Up	9.00	60	2026-01-01
56	Real Estate Bridging Finance Short	16.50	24	2026-01-01
57	Commercial Property Refinancing Line	13.00	144	2026-01-01
58	Syndicated Corporate Infrastructure	11.25	240	2026-01-01
59	Project Finance Renewable Generation	10.00	300	2026-01-01
60	Telecom Spectrum Telecom Expansion	11.75	120	2026-01-01
61	Data Center Hardware Refresh Lease	13.00	48	2026-01-01
62	Software IP Licensing Development	15.50	36	2026-01-01
63	Manufacturing Plant Expansion Credit	12.00	144	2026-01-01
64	Raw Materials Stock Bulk Purchase	14.50	12	2026-01-01
65	FMCG Supply Chain Distributor Term	13.80	24	2026-01-01
66	Wholesale Warehouse Acquisition Loan	14.00	120	2026-01-01
67	Cold Storage Logistics Infrastructure	12.00	84	2026-01-01
68	Pharma Research Lab Equipment Setup	10.50	96	2026-01-01
69	Private Clinic Construction Facility	13.00	180	2026-01-01
70	Diagnostic Center Imaging Systems	12.50	72	2026-01-01
71	University Student Accommodation Real	13.25	144	2026-01-01
72	Primary School Transport Fleet Lease	14.00	60	2026-01-01
73	Technical College Lab Equipment Term	11.50	84	2026-01-01
74	Specialized Aviation Hangar Build	12.00	180	2026-01-01
75	Airport Logistics Warehousing Bond	12.50	120	2026-01-01
76	Freight Forwarder Fleet Optimization	13.90	60	2026-01-01
77	Maritime Vessel Acquisition Term	10.80	240	2026-01-01
78	Port Infrastructure Cargo Terminal	11.00	300	2026-01-01
79	Special Economic Zone Factory Construction	9.80	180	2026-01-01
80	Industrial Park Logistics Warehouse	12.20	144	2026-01-01
81	Mining Heavy Excavator Lease Purchase	14.50	60	2026-01-01
82	Mineral Processing Refinement Plant	12.50	120	2026-01-01
83	Petroleum Retail Station Construction	14.00	96	2026-01-01
84	LPG Distribution Plant Infrastructure	13.00	84	2026-01-01
85	Waste Recycling Facility Engineering	9.50	120	2026-01-01
86	Plastic Circular Economy Plant Credit	10.00	84	2026-01-01
87	Water Purifying Bottling Infrastructure	12.80	72	2026-01-01
88	Textile Factory Spinning Looms Lease	13.20	60	2026-01-01
89	Footwear Manufacturing Expansion Fund	14.00	48	2026-01-01
90	Agro-Processing Grain Silo Complex	11.00	120	2026-01-01
91	Edible Oil Refinery Asset Purchase	12.00	96	2026-01-01
92	Sugar Mill Plant Automation Expansion	11.50	144	2026-01-01
93	Meat Processing Cold Chain Logistics	12.50	60	2026-01-01
94	Animal Feed Mill Infrastructure Term	13.00	84	2026-01-01
95	Fertilizer Blending Facility Capital	11.80	72	2026-01-01
96	Seed Multiplication Irrigation Scheme	10.00	120	2026-01-01
97	Timber Processing Wood Treatment Facility	13.50	60	2026-01-01
98	Pulp & Paper Packaging Production	12.75	96	2026-01-01
99	Cement Factory Eco-Filter Retrofit	10.50	120	2026-01-01
100	Affordable Housing Developer Scheme	9.00	360	2026-01-01
\.


--
-- Data for Name: mobile_banking; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mobile_banking (mobile_banking_id, customer_id, account_id, phone_number, registration_date) FROM stdin;
1	1	1	+250788123401	2024-01-16
2	2	2	+250788123402	2024-01-21
3	3	3	+250788123403	2024-01-23
4	4	4	+250788123404	2024-02-02
5	5	5	+250788123405	2024-02-15
6	6	6	+250788123406	2024-02-19
7	7	7	+250788123407	2024-03-03
8	8	8	+250788123408	2024-03-11
9	9	9	+250788123409	2024-03-16
10	10	10	+250788123410	2024-03-30
11	11	11	+250788123411	2024-04-03
12	12	12	+250788123412	2024-04-13
13	13	13	+250788123413	2024-04-26
14	14	14	+250788123414	2024-05-02
15	15	15	+250788123415	2024-05-10
16	16	16	+250788123416	2024-05-21
17	17	17	+250788123417	2024-06-03
18	18	18	+250788123418	2024-06-12
19	19	19	+250788123419	2024-06-25
20	20	20	+250788123420	2024-07-02
21	21	21	+250788123421	2024-07-16
22	22	22	+250788123422	2024-07-23
23	23	23	+250788123423	2024-08-06
24	24	24	+250788123424	2024-08-20
25	25	25	+250788123425	2024-09-02
26	26	26	+250788123426	2024-09-13
27	27	27	+250788123427	2024-09-28
28	28	28	+250788123428	2024-10-06
29	29	29	+250788123429	2024-10-19
30	30	30	+250788123430	2024-11-03
31	31	31	+250788123431	2024-11-15
32	32	32	+250788123432	2024-12-02
33	33	33	+250788123433	2024-12-16
34	34	34	+250788123434	2024-12-29
35	35	35	+250788123435	2025-01-09
36	36	36	+250788123436	2025-01-20
37	37	37	+250788123437	2025-02-03
38	38	38	+250788123438	2025-02-15
39	39	39	+250788123439	2025-03-02
40	40	40	+250788123440	2025-03-13
41	41	41	+250788123441	2025-03-26
42	42	42	+250788123442	2025-04-06
43	43	43	+250788123443	2025-04-19
44	44	44	+250788123444	2025-05-03
45	45	45	+250788123445	2025-05-16
46	46	46	+250788123446	2025-05-30
47	47	47	+250788123447	2025-06-12
48	48	48	+250788123448	2025-06-24
49	49	49	+250788123449	2025-07-05
50	50	50	+250788123450	2025-07-19
51	51	51	+250788123451	2025-08-02
52	52	52	+250788123452	2025-08-15
53	53	53	+250788123453	2025-09-03
54	54	54	+250788123454	2025-09-16
55	55	55	+250788123455	2025-10-02
56	56	56	+250788123456	2025-10-13
57	57	57	+250788123457	2025-10-27
58	58	58	+250788123458	2025-11-10
59	59	59	+250788123459	2025-11-24
60	60	60	+250788123460	2025-12-06
61	61	61	+250788123461	2025-12-20
62	62	62	+250788123462	2026-01-05
63	63	63	+250788123463	2026-01-16
64	64	64	+250788123464	2026-01-29
65	65	65	+250788123465	2026-02-11
66	66	66	+250788123466	2026-02-23
67	67	67	+250788123467	2026-03-06
68	68	68	+250788123468	2026-03-19
69	69	69	+250788123469	2026-04-02
70	70	70	+250788123470	2026-04-13
71	71	71	+250788123471	2026-04-27
72	72	72	+250788123472	2026-05-11
73	73	73	+250788123473	2026-05-25
74	74	74	+250788123474	2026-06-06
75	75	75	+250788123475	2026-06-19
76	76	76	+250788123476	2026-07-03
77	77	77	+250788123477	2026-07-15
78	78	78	+250788123478	2026-07-18
79	79	79	+250788123479	2024-06-16
80	80	80	+250788123480	2024-07-21
81	81	81	+250788123481	2024-08-06
82	82	82	+250788123482	2024-09-13
83	83	83	+250788123483	2024-10-02
84	84	84	+250788123484	2024-11-16
85	85	85	+250788123485	2024-12-21
86	86	86	+250788123486	2025-01-11
87	87	87	+250788123487	2025-02-19
88	88	88	+250788123488	2025-03-06
89	89	89	+250788123489	2025-04-23
90	90	90	+250788123490	2025-05-15
91	91	91	+250788123491	2025-07-01
92	92	92	+250788123492	2025-07-26
93	93	93	+250788123493	2025-08-12
94	94	94	+250788123494	2025-09-06
95	95	95	+250788123495	2025-10-20
96	96	96	+250788123496	2025-11-03
97	97	97	+250788123497	2025-12-15
98	98	98	+250788123498	2026-01-21
99	99	99	+250788123499	2026-03-01
100	100	100	+250788123500	2026-03-16
\.


--
-- Data for Name: withdrawal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.withdrawal (withdrawal_id, account_id, employee_id, withdrawal_date, withdrawal_amount) FROM stdin;
1	1	1	2024-02-01	50000.00
2	2	2	2024-02-15	15000.00
3	3	3	2024-02-28	500.00
4	4	4	2024-03-05	1200.00
5	5	5	2024-03-20	450000.00
6	6	6	2024-04-02	20000.00
7	7	7	2024-04-18	35000.00
8	8	8	2024-05-01	300.00
9	9	9	2024-05-12	80000.00
10	10	10	2024-05-28	110000.00
11	11	11	2024-06-05	400.00
12	12	12	2024-06-22	25000.00
13	13	13	2024-07-02	300000.00
14	14	14	2024-07-19	900.00
15	15	15	2024-08-01	12000.00
16	16	16	2024-08-14	40000.00
17	17	17	2024-09-02	1500000.00
18	18	18	2024-09-18	2200.00
19	19	19	2024-10-01	65000.00
20	20	20	2024-10-15	95000.00
21	21	21	2024-11-02	800.00
22	22	22	2024-11-20	18000.00
23	23	23	2024-12-01	500000.00
24	24	24	2024-12-15	31000.00
25	25	25	2025-01-04	1500.00
26	26	26	2025-01-22	120000.00
27	27	27	2025-02-05	55000.00
28	28	28	2025-02-18	2700.00
29	29	29	2025-03-02	10000.00
30	30	30	2025-03-19	42000.00
31	31	31	2025-04-01	950000.00
32	32	32	2025-04-14	2100.00
33	33	33	2025-05-02	70000.00
34	34	34	2025-05-18	140000.00
35	35	35	2025-06-01	4500.00
36	36	36	2025-06-15	22000.00
37	37	37	2025-07-02	380000.00
38	38	38	2025-07-20	19000.00
39	39	39	2025-08-01	1100.00
40	40	40	2025-08-14	62000.00
41	41	41	2025-09-02	85000.00
42	42	42	2025-09-18	1300.00
43	43	43	2025-10-01	94000.00
44	44	44	2025-10-15	220000.00
45	45	45	2025-11-02	1800000.00
46	46	46	2025-11-20	2600.00
47	47	47	2025-12-01	43000.00
48	48	48	2025-12-15	68000.00
49	49	49	2026-01-05	1800.00
50	50	50	2026-01-22	24000.00
51	51	51	2026-02-02	410000.00
52	52	52	2026-02-18	15000.00
53	53	53	2026-03-01	950.00
54	54	54	2026-03-15	52000.00
55	55	55	2026-04-02	98000.00
56	56	56	2026-04-18	2100.00
57	57	57	2026-05-01	135000.00
58	58	58	2026-05-14	260000.00
59	59	59	2026-06-02	1200000.00
60	60	60	2026-06-19	3100.00
61	61	61	2026-07-01	48000.00
62	62	62	2026-07-15	85000.00
63	63	63	2026-07-17	3500.00
64	64	64	2026-02-10	22000.00
65	65	65	2026-03-01	310000.00
66	66	66	2026-03-12	2800.00
67	67	67	2026-04-05	1400.00
68	68	68	2026-04-20	64000.00
69	69	69	2026-05-02	115000.00
70	70	70	2026-05-18	2400.00
71	71	71	2026-06-01	140000.00
72	72	72	2026-06-15	270000.00
73	73	73	2026-07-02	2100000.00
74	74	74	2026-07-14	4100.00
75	75	75	2026-07-16	38000.00
76	76	76	2024-10-01	73000.00
77	77	77	2024-11-12	1100.00
78	78	78	2024-12-05	21000.00
79	79	79	2024-07-01	15000.00
80	80	80	2024-08-15	44000.00
81	81	81	2024-09-01	650.00
82	82	82	2024-10-10	1400.00
83	83	83	2024-11-02	290000.00
84	84	84	2024-12-18	22000.00
85	85	85	2025-01-15	55000.00
86	86	86	2025-02-02	1300.00
87	87	87	2025-03-12	92000.00
88	88	88	2025-04-01	165000.00
89	89	89	2025-05-10	500.00
90	90	90	2025-06-02	34000.00
91	91	91	2025-07-15	520000.00
92	92	92	2025-08-20	2600.00
93	93	93	2025-09-05	13000.00
94	94	94	2025-10-12	48000.00
95	95	95	2025-11-01	1100000.00
96	96	96	2025-12-04	1700.00
97	97	97	2026-01-10	63000.00
98	98	98	2026-02-25	130000.00
99	99	99	2026-03-20	4200.00
100	100	100	2026-04-05	25000.00
9991	1	1	2026-07-16	25000.00
9998	1	1	2026-07-19	85000.00
888	888	1	2026-01-16	25000.00
889	889	1	2026-01-16	5000.00
1601	1601	1601	2026-02-01	50000.00
1602	1601	1601	2026-02-02	50000.00
1603	1601	1601	2026-02-03	50000.00
1604	1601	1601	2026-02-04	50000.00
1605	1601	1601	2026-02-05	50000.00
1606	1601	1601	2026-02-06	50000.00
1607	1601	1602	2026-02-01	100000.00
1608	1601	1602	2026-02-02	100000.00
\.


--
-- Name: account_type_account_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.account_type_account_type_id_seq', 100, true);


--
-- Name: bank_account_account_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_account_account_id_seq', 100, true);


--
-- Name: bank_branch_branch_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_branch_branch_id_seq', 100, true);


--
-- Name: bank_card_card_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_card_card_id_seq', 100, true);


--
-- Name: bank_employee_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_employee_employee_id_seq', 100, true);


--
-- Name: beneficiary_beneficiary_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.beneficiary_beneficiary_id_seq', 100, true);


--
-- Name: branch_target_target_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.branch_target_target_id_seq', 100, true);


--
-- Name: collateral_collateral_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.collateral_collateral_id_seq', 100, true);


--
-- Name: currency_currency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.currency_currency_id_seq', 102, true);


--
-- Name: customer_complaint_complaint_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_complaint_complaint_id_seq', 100, true);


--
-- Name: customer_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_customer_id_seq', 100, true);


--
-- Name: deposit_deposit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deposit_deposit_id_seq', 100, true);


--
-- Name: fixed_deposit_fixed_deposit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fixed_deposit_fixed_deposit_id_seq', 100, true);


--
-- Name: guarantor_guarantor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.guarantor_guarantor_id_seq', 100, true);


--
-- Name: insurance_policy_policy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insurance_policy_policy_id_seq', 100, true);


--
-- Name: loan_loan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loan_loan_id_seq', 100, true);


--
-- Name: loan_repayment_repayment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loan_repayment_repayment_id_seq', 100, true);


--
-- Name: loan_type_loan_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loan_type_loan_type_id_seq', 100, true);


--
-- Name: mobile_banking_mobile_banking_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mobile_banking_mobile_banking_id_seq', 101, true);


--
-- Name: withdrawal_withdrawal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.withdrawal_withdrawal_id_seq', 100, true);


--
-- Name: account_type account_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_type
    ADD CONSTRAINT account_type_pkey PRIMARY KEY (account_type_id);


--
-- Name: bank_account bank_account_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_account
    ADD CONSTRAINT bank_account_pkey PRIMARY KEY (account_id);


--
-- Name: bank_branch bank_branch_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_branch
    ADD CONSTRAINT bank_branch_pkey PRIMARY KEY (branch_id);


--
-- Name: bank_card bank_card_card_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_card
    ADD CONSTRAINT bank_card_card_number_key UNIQUE (card_number);


--
-- Name: bank_card bank_card_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_card
    ADD CONSTRAINT bank_card_pkey PRIMARY KEY (card_id);


--
-- Name: bank_employee bank_employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_employee
    ADD CONSTRAINT bank_employee_pkey PRIMARY KEY (employee_id);


--
-- Name: beneficiary beneficiary_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.beneficiary
    ADD CONSTRAINT beneficiary_pkey PRIMARY KEY (beneficiary_id);


--
-- Name: branch_target branch_target_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.branch_target
    ADD CONSTRAINT branch_target_pkey PRIMARY KEY (target_id);


--
-- Name: collateral collateral_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.collateral
    ADD CONSTRAINT collateral_pkey PRIMARY KEY (collateral_id);


--
-- Name: currency currency_currency_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.currency
    ADD CONSTRAINT currency_currency_code_key UNIQUE (currency_code);


--
-- Name: currency currency_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.currency
    ADD CONSTRAINT currency_pkey PRIMARY KEY (currency_id);


--
-- Name: customer_complaint customer_complaint_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_complaint
    ADD CONSTRAINT customer_complaint_pkey PRIMARY KEY (complaint_id);


--
-- Name: customer customer_national_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_national_id_key UNIQUE (national_id);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customer_id);


--
-- Name: deposit deposit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deposit
    ADD CONSTRAINT deposit_pkey PRIMARY KEY (deposit_id);


--
-- Name: fixed_deposit fixed_deposit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixed_deposit
    ADD CONSTRAINT fixed_deposit_pkey PRIMARY KEY (fixed_deposit_id);


--
-- Name: guarantor guarantor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guarantor
    ADD CONSTRAINT guarantor_pkey PRIMARY KEY (guarantor_id);


--
-- Name: insurance_policy insurance_policy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurance_policy
    ADD CONSTRAINT insurance_policy_pkey PRIMARY KEY (policy_id);


--
-- Name: loan loan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT loan_pkey PRIMARY KEY (loan_id);


--
-- Name: loan_repayment loan_repayment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan_repayment
    ADD CONSTRAINT loan_repayment_pkey PRIMARY KEY (repayment_id);


--
-- Name: loan_type loan_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan_type
    ADD CONSTRAINT loan_type_pkey PRIMARY KEY (loan_type_id);


--
-- Name: mobile_banking mobile_banking_account_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mobile_banking
    ADD CONSTRAINT mobile_banking_account_id_key UNIQUE (account_id);


--
-- Name: mobile_banking mobile_banking_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mobile_banking
    ADD CONSTRAINT mobile_banking_pkey PRIMARY KEY (mobile_banking_id);


--
-- Name: withdrawal withdrawal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.withdrawal
    ADD CONSTRAINT withdrawal_pkey PRIMARY KEY (withdrawal_id);


--
-- Name: bank_account bank_account_account_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_account
    ADD CONSTRAINT bank_account_account_type_id_fkey FOREIGN KEY (account_type_id) REFERENCES public.account_type(account_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bank_account bank_account_branch_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_account
    ADD CONSTRAINT bank_account_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.bank_branch(branch_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bank_account bank_account_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_account
    ADD CONSTRAINT bank_account_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bank_card bank_card_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_card
    ADD CONSTRAINT bank_card_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.bank_account(account_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: bank_employee bank_employee_branch_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_employee
    ADD CONSTRAINT bank_employee_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.bank_branch(branch_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: beneficiary beneficiary_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.beneficiary
    ADD CONSTRAINT beneficiary_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: branch_target branch_target_account_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.branch_target
    ADD CONSTRAINT branch_target_account_type_id_fkey FOREIGN KEY (account_type_id) REFERENCES public.account_type(account_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: branch_target branch_target_branch_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.branch_target
    ADD CONSTRAINT branch_target_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.bank_branch(branch_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: collateral collateral_loan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.collateral
    ADD CONSTRAINT collateral_loan_id_fkey FOREIGN KEY (loan_id) REFERENCES public.loan(loan_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: customer_complaint customer_complaint_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_complaint
    ADD CONSTRAINT customer_complaint_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_complaint customer_complaint_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_complaint
    ADD CONSTRAINT customer_complaint_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.bank_employee(employee_id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: deposit deposit_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deposit
    ADD CONSTRAINT deposit_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.bank_account(account_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: deposit deposit_currency_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deposit
    ADD CONSTRAINT deposit_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES public.currency(currency_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: fixed_deposit fixed_deposit_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixed_deposit
    ADD CONSTRAINT fixed_deposit_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.bank_account(account_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: fixed_deposit fixed_deposit_currency_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixed_deposit
    ADD CONSTRAINT fixed_deposit_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES public.currency(currency_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: guarantor guarantor_loan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guarantor
    ADD CONSTRAINT guarantor_loan_id_fkey FOREIGN KEY (loan_id) REFERENCES public.loan(loan_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: insurance_policy insurance_policy_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurance_policy
    ADD CONSTRAINT insurance_policy_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: insurance_policy insurance_policy_loan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurance_policy
    ADD CONSTRAINT insurance_policy_loan_id_fkey FOREIGN KEY (loan_id) REFERENCES public.loan(loan_id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: loan loan_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT loan_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loan loan_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT loan_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.bank_employee(employee_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loan loan_loan_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT loan_loan_type_id_fkey FOREIGN KEY (loan_type_id) REFERENCES public.loan_type(loan_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loan_repayment loan_repayment_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan_repayment
    ADD CONSTRAINT loan_repayment_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.bank_account(account_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loan_repayment loan_repayment_loan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan_repayment
    ADD CONSTRAINT loan_repayment_loan_id_fkey FOREIGN KEY (loan_id) REFERENCES public.loan(loan_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: mobile_banking mobile_banking_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mobile_banking
    ADD CONSTRAINT mobile_banking_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.bank_account(account_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: mobile_banking mobile_banking_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mobile_banking
    ADD CONSTRAINT mobile_banking_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: withdrawal withdrawal_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.withdrawal
    ADD CONSTRAINT withdrawal_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.bank_account(account_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: withdrawal withdrawal_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.withdrawal
    ADD CONSTRAINT withdrawal_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.bank_employee(employee_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict PU94SGxr7IaCjGw9uU4EKc7F9D71dF1grxuvqVxodo5JeDnm5FLqCmImB6GseAu

