import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第十五条（节选）　城市规划区内的各类建设工程项目附属绿化工程的建设，适用下列规定：（一）自然资源主管部门在收到建设单位报送的附属绿化工程设计方案时应当抄送城市绿化行政主管部门；（二）附属绿化工程设计方案按照基本建设程序审批时，城市绿化行政主管部门应当参加审查；（三）建设单位应当按照批准的附属绿化工程设计方案进行施工；（四）工程建设项目竣工验收时，验收组织单位应当听取城市绿化行政主管部门对附属绿化工程施工的意见。
连续编号分项核对·列举事项的分项归属
-/
def check_5a6c76bd6ca1_15 : Rule :=
  ⟨"城市规划区内的各类建设工程项目附属绿化工程的建设，适用下列规定：", .candidate, ["自然资源主管部门在收到建设单位报送的附属绿化工程设计方案时应当抄送城市绿化行政主管部门", "附属绿化工程设计方案按照基本建设程序审批时，城市绿化行政主管部门应当参加审查", "建设单位应当按照批准的附属绿化工程设计方案进行施工", "工程建设项目竣工验收时，验收组织单位应当听取城市绿化行政主管部门对附属绿化工程施工的意见"]⟩
theorem rule_5a6c76bd6ca1_15 (e : Evidence) :
    confirmed check_5a6c76bd6ca1_15 e = true ↔ e.sameCase = true ∧ e.common check_5a6c76bd6ca1_15.head = .yes ∧
      (∃ s ∈ check_5a6c76bd6ca1_15.items, matched check_5a6c76bd6ca1_15 e s = true) ∧
      (requiresAll check_5a6c76bd6ca1_15.mode = true → ∀ s ∈ check_5a6c76bd6ca1_15.items, accounted check_5a6c76bd6ca1_15 e s = true) :=
  confirmed_iff check_5a6c76bd6ca1_15 e
set_option maxRecDepth 4096 in
example : tests check_5a6c76bd6ca1_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第五十一条（节选）　对向大气排放污染物，损害社会公共利益的行为，符合下列条件的社会组织可以向人民法院提起大气污染环境公益诉讼：（一）依法在设区的市级以上人民政府民政部门登记；（二）专门从事环境保护公益活动连续五年以上且无违法记录。
连续编号分项核对·列举事项的分项归属
-/
def check_6f8457095d3f_51 : Rule :=
  ⟨"对向大气排放污染物，损害社会公共利益的行为，符合下列条件的社会组织可以向人民法院提起大气污染环境公益诉讼：", .candidate, ["依法在设区的市级以上人民政府民政部门登记", "专门从事环境保护公益活动连续五年以上且无违法记录"]⟩
theorem rule_6f8457095d3f_51 (e : Evidence) :
    confirmed check_6f8457095d3f_51 e = true ↔ e.sameCase = true ∧ e.common check_6f8457095d3f_51.head = .yes ∧
      (∃ s ∈ check_6f8457095d3f_51.items, matched check_6f8457095d3f_51 e s = true) ∧
      (requiresAll check_6f8457095d3f_51.mode = true → ∀ s ∈ check_6f8457095d3f_51.items, accounted check_6f8457095d3f_51 e s = true) :=
  confirmed_iff check_6f8457095d3f_51 e
set_option maxRecDepth 4096 in
example : tests check_6f8457095d3f_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，对发生清单所列相关联失信行为的，采取下列一项或者多项惩戒措施：（一）列为重点监管对象，提高抽查比例，增加检查频次，加强现场检查；（二）在政府采购、政府投资工程建设招标投标、公共资源交易等活动中，给予信用减分、降低信用等级；（三）申请政府补贴、政策支持事项中，给予相应限制；（四）对失信主体约谈；（五）法律、法规和国家规定的其他惩戒措施。
连续编号分项核对·列举事项的分项归属
-/
def check_409d5a319aa2_40 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，对发生清单所列相关联失信行为的，采取下列一项或者多项惩戒措施：", .candidate, ["列为重点监管对象，提高抽查比例，增加检查频次，加强现场检查", "在政府采购、政府投资工程建设招标投标、公共资源交易等活动中，给予信用减分、降低信用等级", "申请政府补贴、政策支持事项中，给予相应限制", "对失信主体约谈", "法律、法规和国家规定的其他惩戒措施"]⟩
theorem rule_409d5a319aa2_40 (e : Evidence) :
    confirmed check_409d5a319aa2_40 e = true ↔ e.sameCase = true ∧ e.common check_409d5a319aa2_40.head = .yes ∧
      (∃ s ∈ check_409d5a319aa2_40.items, matched check_409d5a319aa2_40 e s = true) ∧
      (requiresAll check_409d5a319aa2_40.mode = true → ∀ s ∈ check_409d5a319aa2_40.items, accounted check_409d5a319aa2_40 e s = true) :=
  confirmed_iff check_409d5a319aa2_40 e
set_option maxRecDepth 4096 in
example : tests check_409d5a319aa2_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
