import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十六条（节选）　人均土地少、不能保障一户拥有一处宅基地的地区，县（市、区）人民政府在尊重农村村民意愿的基础上，可以通过统建、联建和建造公寓式住宅等方式保障农村村民实现户有所居。
可选办理方式
-/
def check_ff1f1d0a0ad6_56 : Rule := ⟨"人均土地少、不能保障一户拥有一处宅基地的地区，县（市、区）人民政府在尊重农村村民意愿的基础上，", none, none, .method, "通过", "统建、联建和建造公寓式住宅等方式保障农村村民实现户有所居"⟩
theorem rule_ff1f1d0a0ad6_56 (e : Evidence) (c : Claim) :
    review check_ff1f1d0a0ad6_56 e c = .supported ↔ supported check_ff1f1d0a0ad6_56 e c :=
  supported_iff check_ff1f1d0a0ad6_56 e c
example : tests check_ff1f1d0a0ad6_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十七条（节选）　县级以上人民政府负有安全生产监督管理职责的部门可以通过政府购买服务的方式委托安全生产服务机构为安全生产提供技术服务，
可选办理方式
-/
def check_8f7023be3ad0_47 : Rule := ⟨"县级以上人民政府负有安全生产监督管理职责的部门", none, none, .method, "通过", "政府购买服务的方式委托安全生产服务机构为安全生产提供技术服务"⟩
theorem rule_8f7023be3ad0_47 (e : Evidence) (c : Claim) :
    review check_8f7023be3ad0_47 e c = .supported ↔ supported check_8f7023be3ad0_47 e c :=
  supported_iff check_8f7023be3ad0_47 e c
example : tests check_8f7023be3ad0_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十七条（节选）　家庭服务经营者、家庭服务人员与家庭服务消费者之间发生争议时，可以先行协商解决，
可选办理方式
-/
def check_0a83b2fe9373_47 : Rule := ⟨"家庭服务经营者、家庭服务人员与家庭服务消费者之间发生争议时，", none, some "先行", .method, "协商", "解决"⟩
theorem rule_0a83b2fe9373_47 (e : Evidence) (c : Claim) :
    review check_0a83b2fe9373_47 e c = .supported ↔ supported check_0a83b2fe9373_47 e c :=
  supported_iff check_0a83b2fe9373_47 e c
example : tests check_0a83b2fe9373_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
