import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第十六条（节选）　代表团团长职责：（一）召集并主持代表团全体会议；（二）组织代表团审议议案和有关报告；（三）反映代表团对议案和有关报告的审议意见；（四）主持在代表团会议上的询问、质询；（五）处理代表团的其他事项。
职责清单中适用项目的记录
-/
def check_d46332588422_16 : Rule :=
  ⟨"代表团团长职责：", .role, ["召集并主持代表团全体会议", "组织代表团审议议案和有关报告", "反映代表团对议案和有关报告的审议意见", "主持在代表团会议上的询问、质询", "处理代表团的其他事项"]⟩
theorem rule_d46332588422_16 (e : Evidence) :
    confirmed check_d46332588422_16 e = true ↔ e.sameCase = true ∧ e.common check_d46332588422_16.head = .yes ∧
      (∃ s ∈ check_d46332588422_16.items, matched check_d46332588422_16 e s = true) ∧
      (requiresAll check_d46332588422_16.mode = true → ∀ s ∈ check_d46332588422_16.items, accounted check_d46332588422_16 e s = true) :=
  confirmed_iff check_d46332588422_16 e
set_option maxRecDepth 4096 in
example : tests check_d46332588422_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十条（节选）　主席团处理下列事项：（一）根据会议议程决定会议日程；（二）决定大会副秘书长人选；（三）决定表决议案方式；（四）决定会议期间代表提出议案的截止时间；（五）听取和审议关于议案、质询案、罢免案处理意见的报告，决定会议期间提出的议案、质询案、罢免案是否列入会议议程；（六）听取和审议大会秘书处和有关专门委员会关于各项议案和报告审议、审查情况的报告，决定是否将议案和决定草案、决议草案提请会议表决；（七）听取关于国家机构组成人员人选名单的说明，提名由会议选举的国家机构组成人员的人选，依照法定程序确定正式候选人名单；（八）提出会议选举的办法草案；（九）组织由会议选举和通过的国家机构组成人员的宪法宣誓；（十）其他应当由主席团处理的事项。
列举事项的分项归属
-/
def check_d46332588422_20 : Rule :=
  ⟨"主席团处理下列事项：", .candidate, ["根据会议议程决定会议日程", "决定大会副秘书长人选", "决定表决议案方式", "决定会议期间代表提出议案的截止时间", "听取和审议关于议案、质询案、罢免案处理意见的报告，决定会议期间提出的议案、质询案、罢免案是否列入会议议程", "听取和审议大会秘书处和有关专门委员会关于各项议案和报告审议、审查情况的报告，决定是否将议案和决定草案、决议草案提请会议表决", "听取关于国家机构组成人员人选名单的说明，提名由会议选举的国家机构组成人员的人选，依照法定程序确定正式候选人名单", "提出会议选举的办法草案", "组织由会议选举和通过的国家机构组成人员的宪法宣誓", "其他应当由主席团处理的事项"]⟩
theorem rule_d46332588422_20 (e : Evidence) :
    confirmed check_d46332588422_20 e = true ↔ e.sameCase = true ∧ e.common check_d46332588422_20.head = .yes ∧
      (∃ s ∈ check_d46332588422_20.items, matched check_d46332588422_20 e s = true) ∧
      (requiresAll check_d46332588422_20.mode = true → ∀ s ∈ check_d46332588422_20.items, accounted check_d46332588422_20 e s = true) :=
  confirmed_iff check_d46332588422_20 e
set_option maxRecDepth 4096 in
example : tests check_d46332588422_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十一条（节选）　质询案的范围：（一）有关实施宪法、法律、行政法规和地方性法规方面的问题；（二）有关贯彻国家方针、政策方面的问题；（三）有关重大决策和工作方面的问题；（四）有关重大失职和渎职的问题；（五）其他需要质询的事项。
列举事项的分项归属
-/
def check_d46332588422_61 : Rule :=
  ⟨"质询案的范围：", .candidate, ["有关实施宪法、法律、行政法规和地方性法规方面的问题", "有关贯彻国家方针、政策方面的问题", "有关重大决策和工作方面的问题", "有关重大失职和渎职的问题", "其他需要质询的事项"]⟩
theorem rule_d46332588422_61 (e : Evidence) :
    confirmed check_d46332588422_61 e = true ↔ e.sameCase = true ∧ e.common check_d46332588422_61.head = .yes ∧
      (∃ s ∈ check_d46332588422_61.items, matched check_d46332588422_61 e s = true) ∧
      (requiresAll check_d46332588422_61.mode = true → ∀ s ∈ check_d46332588422_61.items, accounted check_d46332588422_61 e s = true) :=
  confirmed_iff check_d46332588422_61 e
set_option maxRecDepth 4096 in
example : tests check_d46332588422_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十条（节选）　市、旗县区人民政府生态环境主管部门对饮用水水源保护的下列事项进行监督检查：（一）保护区和准保护区的污染物排放情况；（二）开发利用活动对水体的污染情况；（三）水污染物排放达标和重点水污染物排放总量执行情况。
列举事项的分项归属
-/
def check_bf934df222ff_20 : Rule :=
  ⟨"市、旗县区人民政府生态环境主管部门对饮用水水源保护的下列事项进行监督检查：", .candidate, ["保护区和准保护区的污染物排放情况", "开发利用活动对水体的污染情况", "水污染物排放达标和重点水污染物排放总量执行情况"]⟩
theorem rule_bf934df222ff_20 (e : Evidence) :
    confirmed check_bf934df222ff_20 e = true ↔ e.sameCase = true ∧ e.common check_bf934df222ff_20.head = .yes ∧
      (∃ s ∈ check_bf934df222ff_20.items, matched check_bf934df222ff_20 e s = true) ∧
      (requiresAll check_bf934df222ff_20.mode = true → ∀ s ∈ check_bf934df222ff_20.items, accounted check_bf934df222ff_20 e s = true) :=
  confirmed_iff check_bf934df222ff_20 e
set_option maxRecDepth 4096 in
example : tests check_bf934df222ff_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十一条（节选）　市、旗县区人民政府水行政主管部门对饮用水水资源保护的下列事项进行监督检查：（一）饮用水水资源保护措施的落实情况；（二）水利工程设施及其他建设项目对饮用水水资源的影响情况；（三）水土保持方案实施情况；（四）水资源的合理利用情况。
列举事项的分项归属
-/
def check_bf934df222ff_21 : Rule :=
  ⟨"市、旗县区人民政府水行政主管部门对饮用水水资源保护的下列事项进行监督检查：", .candidate, ["饮用水水资源保护措施的落实情况", "水利工程设施及其他建设项目对饮用水水资源的影响情况", "水土保持方案实施情况", "水资源的合理利用情况"]⟩
theorem rule_bf934df222ff_21 (e : Evidence) :
    confirmed check_bf934df222ff_21 e = true ↔ e.sameCase = true ∧ e.common check_bf934df222ff_21.head = .yes ∧
      (∃ s ∈ check_bf934df222ff_21.items, matched check_bf934df222ff_21 e s = true) ∧
      (requiresAll check_bf934df222ff_21.mode = true → ∀ s ∈ check_bf934df222ff_21.items, accounted check_bf934df222ff_21 e s = true) :=
  confirmed_iff check_bf934df222ff_21 e
set_option maxRecDepth 4096 in
example : tests check_bf934df222ff_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
