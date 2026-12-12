import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十一条（节选）　新建住宅小区配套建设的养老服务设施竣工后，住房城乡建设部门应当会同民政部门开展联合验收，
会同办理
-/
def check_0acd04453aeb_11 : Rule := ⟨.joint, "新建住宅小区配套建设的养老服务设施竣工后，住房城乡建设部门", "会同民政部门", "开展联合验收"⟩
theorem rule_0acd04453aeb_11 (e : Evidence) :
    review check_0acd04453aeb_11 e = .complete ↔ fulfilled check_0acd04453aeb_11 e :=
  complete_iff check_0acd04453aeb_11 e
example : tests check_0acd04453aeb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十条（节选）　养老机构服务主体资质、服务项目、服务内容、收费标准、收费依据应当向社会公布并接受监督。
社会公开
-/
def check_0acd04453aeb_30 : Rule := ⟨.publicNotice, "养老机构服务主体资质、服务项目、服务内容、收费标准、收费依据", "向社会", "公布并接受监督"⟩
theorem rule_0acd04453aeb_30 (e : Evidence) :
    review check_0acd04453aeb_30 e = .complete ↔ fulfilled check_0acd04453aeb_30 e :=
  complete_iff check_0acd04453aeb_30 e
example : tests check_0acd04453aeb_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十九条（节选）　民政部门应当定期对养老机构、组织的人员配备、环境设施设备、运营管理、服务质量等进行监督检查，
周期办理
-/
def check_0acd04453aeb_49 : Rule := ⟨.period, "民政部门", "定期", "对养老机构、组织的人员配备、环境设施设备、运营管理、服务质量等进行监督检查"⟩
theorem rule_0acd04453aeb_49 (e : Evidence) :
    review check_0acd04453aeb_49 e = .complete ↔ fulfilled check_0acd04453aeb_49 e :=
  complete_iff check_0acd04453aeb_49 e
example : tests check_0acd04453aeb_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第五十条（节选）　民政部门应当及时向社会公布备案的机构名单，
及时办理
-/
def check_0acd04453aeb_50 : Rule := ⟨.time, "民政部门", "及时", "向社会公布备案的机构名单"⟩
theorem rule_0acd04453aeb_50 (e : Evidence) :
    review check_0acd04453aeb_50 e = .complete ↔ fulfilled check_0acd04453aeb_50 e :=
  complete_iff check_0acd04453aeb_50 e
example : tests check_0acd04453aeb_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第三十条（节选）　受理投诉、举报的部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，
社会公开
-/
def check_dadf61f4a22f_30 : Rule := ⟨.publicNotice, "受理投诉、举报的部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限"⟩
theorem rule_dadf61f4a22f_30 (e : Evidence) :
    review check_dadf61f4a22f_30 e = .complete ↔ fulfilled check_dadf61f4a22f_30 e :=
  complete_iff check_dadf61f4a22f_30 e
example : tests check_dadf61f4a22f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
