import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十六条（节选）　工业固体废物综合利用企业利用工业固体废物作为产品或者生产替代原料的，应当符合如下要求：（一）符合国家、地方制定或行业通行的被替代原料生产的产品质量的国家标准、行业标准；（二）符合相关国家污染物排放（控制）标准或技术规范要求；
列举前两项分别核对
-/
def check_db5909ecc6ec_16 : Rule :=
  ⟨"工业固体废物综合利用企业利用工业固体废物作为产品或者生产替代原料的，应当符合如下要求", .must, "符合国家、地方制定或行业通行的被替代原料生产的产品质量的国家标准、行业标准", "符合相关国家污染物排放（控制）标准或技术规范要求"⟩
theorem rule_db5909ecc6ec_16 (e : Evidence) (i : Position) :
    review check_db5909ecc6ec_16 e i = .fulfilled ↔
    e.applies check_db5909ecc6ec_16 i (words check_db5909ecc6ec_16 i) = .yes ∧
    e.fact check_db5909ecc6ec_16 i (words check_db5909ecc6ec_16 i) = .yes :=
  positive_iff check_db5909ecc6ec_16 e i
example : tests check_db5909ecc6ec_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十条（节选）　市人民政府应当组织有关工程主管部门做好如下政务服务工作：（一）制定并公布本市工程建设项目风险划分标准和风险等级目录，规范审批流程，并推动市发展改革、自然资源等部门实行差异化审批和精准化监管；（二）简化立项用地规划许可、建设工程规划许可、施工许可、竣工验收等各审批阶段的流程；
列举前两项分别核对
-/
def check_72e00d8bb50e_10 : Rule :=
  ⟨"市人民政府应当组织有关工程主管部门做好如下政务服务工作", .must, "制定并公布本市工程建设项目风险划分标准和风险等级目录，规范审批流程，并推动市发展改革、自然资源等部门实行差异化审批和精准化监管", "简化立项用地规划许可、建设工程规划许可、施工许可、竣工验收等各审批阶段的流程"⟩
theorem rule_72e00d8bb50e_10 (e : Evidence) (i : Position) :
    review check_72e00d8bb50e_10 e i = .fulfilled ↔
    e.applies check_72e00d8bb50e_10 i (words check_72e00d8bb50e_10 i) = .yes ∧
    e.fact check_72e00d8bb50e_10 i (words check_72e00d8bb50e_10 i) = .yes :=
  positive_iff check_72e00d8bb50e_10 e i
example : tests check_72e00d8bb50e_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
