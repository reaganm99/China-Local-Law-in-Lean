import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第二条（节选）　地区人大工委是省人大常委会在大兴安岭地区设立的工作委员会，是省人大常委会派出的工作机构，对省人大常委会负责并报告工作。
机构职责、服务范围及款项承担
-/
-- 限大兴安岭地区的派出机关及工作报告对象。第一项取「地区人大工委」这类主体或条件，第二项取「省人大常委会」这类对应事项。
def listedPair_4327833460a0_2 (scope item : String) : Bool :=
  (["地区人大工委"] : List String).contains scope && (["省人大常委会"] : List String).contains item
theorem rule_4327833460a0_2 (s i : String) :
    listedPair_4327833460a0_2 s i = true ↔ s ∈ (["地区人大工委"] : List String) ∧ i ∈ (["省人大常委会"] : List String) := by
  simp only [listedPair_4327833460a0_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4327833460a0_2 "地区人大工委" "省人大常委会" = true := by decide
example : listedPair_4327833460a0_2 "地区人大工委" "省人大常委会" = true := by decide
example : listedPair_4327833460a0_2 "地区人大工委" "未列事项" = false := by decide
example : listedPair_4327833460a0_2 "未列对象" "省人大常委会" = false := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十一条（节选）　职工代表的义务：代表和维护职工的合法权益，反映职工的意见和要求，执行职工代表大会的决议、决定，做好职工代表大会交办的各项工作。
机构职责、服务范围及款项承担
-/
-- 核对列明的代表义务。第一项取「职工代表」这类主体或条件，第二项取「代表和维护职工的合法权益」这类对应事项。
def listedPair_6093593b1cdf_21 (scope item : String) : Bool :=
  (["职工代表"] : List String).contains scope && (["代表和维护职工的合法权益", "反映职工的意见和要求"] : List String).contains item
theorem rule_6093593b1cdf_21 (s i : String) :
    listedPair_6093593b1cdf_21 s i = true ↔ s ∈ (["职工代表"] : List String) ∧ i ∈ (["代表和维护职工的合法权益", "反映职工的意见和要求"] : List String) := by
  simp only [listedPair_6093593b1cdf_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6093593b1cdf_21 "职工代表" "代表和维护职工的合法权益" = true := by decide
example : listedPair_6093593b1cdf_21 "职工代表" "反映职工的意见和要求" = true := by decide
example : listedPair_6093593b1cdf_21 "职工代表" "未列事项" = false := by decide
example : listedPair_6093593b1cdf_21 "未列对象" "反映职工的意见和要求" = false := by decide

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十四条（节选）　村建立承包合同管理小组，由村民委员会主任、会计、调解主任和村民代表组成，由村民委员会主任兼任组长。
机构职责、服务范围及款项承担
-/
-- 核对组成人员，组长职务另核。第一项取「承包合同管理小组」这类主体或条件，第二项取「村民委员会主任」这类对应事项。
def listedPair_0df572eb6a0a_24 (scope item : String) : Bool :=
  (["承包合同管理小组"] : List String).contains scope && (["村民委员会主任", "会计", "调解主任", "村民代表"] : List String).contains item
theorem rule_0df572eb6a0a_24 (s i : String) :
    listedPair_0df572eb6a0a_24 s i = true ↔ s ∈ (["承包合同管理小组"] : List String) ∧ i ∈ (["村民委员会主任", "会计", "调解主任", "村民代表"] : List String) := by
  simp only [listedPair_0df572eb6a0a_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0df572eb6a0a_24 "承包合同管理小组" "村民委员会主任" = true := by decide
example : listedPair_0df572eb6a0a_24 "承包合同管理小组" "村民代表" = true := by decide
example : listedPair_0df572eb6a0a_24 "承包合同管理小组" "未列事项" = false := by decide
example : listedPair_0df572eb6a0a_24 "未列对象" "村民代表" = false := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三十三条（节选）　司法鉴定人在人民法院指定日期出庭作证所发生的交通费、住宿费、误餐费和误工补贴等必要费用，由申请人先行垫付，司法鉴定机构代为收取。
机构职责、服务范围及款项承担
-/
-- 限司法鉴定人按法院指定日期作证的必要费用，逐项核对先行垫付人。第一项取「交通费」这类主体或条件，第二项取「申请人」这类对应事项。
def listedPair_a7757cac9279_33 (scope item : String) : Bool :=
  (["交通费", "住宿费", "误餐费", "误工补贴"] : List String).contains scope && (["申请人"] : List String).contains item
theorem rule_a7757cac9279_33 (s i : String) :
    listedPair_a7757cac9279_33 s i = true ↔ s ∈ (["交通费", "住宿费", "误餐费", "误工补贴"] : List String) ∧ i ∈ (["申请人"] : List String) := by
  simp only [listedPair_a7757cac9279_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a7757cac9279_33 "交通费" "申请人" = true := by decide
example : listedPair_a7757cac9279_33 "误工补贴" "申请人" = true := by decide
example : listedPair_a7757cac9279_33 "交通费" "未列事项" = false := by decide
example : listedPair_a7757cac9279_33 "未列对象" "申请人" = false := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第六条（节选）　及时修缮公有房产，保证基本使用功能，是产权单位应尽的责任。
机构职责、服务范围及款项承担
-/
-- 核对及时修缮和保证基本使用功能的责任人。第一项取「公有房产」这类主体或条件，第二项取「产权单位」这类对应事项。
def listedPair_3cb78e362f64_6 (scope item : String) : Bool :=
  (["公有房产"] : List String).contains scope && (["产权单位"] : List String).contains item
theorem rule_3cb78e362f64_6 (s i : String) :
    listedPair_3cb78e362f64_6 s i = true ↔ s ∈ (["公有房产"] : List String) ∧ i ∈ (["产权单位"] : List String) := by
  simp only [listedPair_3cb78e362f64_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3cb78e362f64_6 "公有房产" "产权单位" = true := by decide
example : listedPair_3cb78e362f64_6 "公有房产" "产权单位" = true := by decide
example : listedPair_3cb78e362f64_6 "公有房产" "未列事项" = false := by decide
example : listedPair_3cb78e362f64_6 "未列对象" "产权单位" = false := by decide

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十一条（节选）　教师考核结果记入本人业务档案，作为受聘任教、晋升职务和工资、实施奖惩的重要依据。
机构职责、服务范围及款项承担
-/
-- 仅核对原文列举的重要依据用途。第一项取「教师考核结果」这类主体或条件，第二项取「受聘任教」这类对应事项。
def listedPair_34ed1c097421_21 (scope item : String) : Bool :=
  (["教师考核结果"] : List String).contains scope && (["受聘任教", "晋升职务和工资", "实施奖惩"] : List String).contains item
theorem rule_34ed1c097421_21 (s i : String) :
    listedPair_34ed1c097421_21 s i = true ↔ s ∈ (["教师考核结果"] : List String) ∧ i ∈ (["受聘任教", "晋升职务和工资", "实施奖惩"] : List String) := by
  simp only [listedPair_34ed1c097421_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_34ed1c097421_21 "教师考核结果" "受聘任教" = true := by decide
example : listedPair_34ed1c097421_21 "教师考核结果" "实施奖惩" = true := by decide
example : listedPair_34ed1c097421_21 "教师考核结果" "未列事项" = false := by decide
example : listedPair_34ed1c097421_21 "未列对象" "实施奖惩" = false := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十四条（节选）　防洪费用按照政府投入与受益者合理承担的原则筹集。
机构职责、服务范围及款项承担
-/
-- 核对筹集费用的两项原则，未推定各自比例。第一项取「防洪费用」这类主体或条件，第二项取「政府投入」这类对应事项。
def listedPair_d2e42380659c_34 (scope item : String) : Bool :=
  (["防洪费用"] : List String).contains scope && (["政府投入", "受益者合理承担"] : List String).contains item
theorem rule_d2e42380659c_34 (s i : String) :
    listedPair_d2e42380659c_34 s i = true ↔ s ∈ (["防洪费用"] : List String) ∧ i ∈ (["政府投入", "受益者合理承担"] : List String) := by
  simp only [listedPair_d2e42380659c_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2e42380659c_34 "防洪费用" "政府投入" = true := by decide
example : listedPair_d2e42380659c_34 "防洪费用" "受益者合理承担" = true := by decide
example : listedPair_d2e42380659c_34 "防洪费用" "未列事项" = false := by decide
example : listedPair_d2e42380659c_34 "未列对象" "受益者合理承担" = false := by decide

end LocalLaw.Supplement
