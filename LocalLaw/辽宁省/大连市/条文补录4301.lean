import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第三十条（节选）　区（市）县人民政府应当向历史建筑保护责任人下发告知书，明确告知下列保护责任：（一）按照保护规划、保护图则的要求，进行维护和修缮，保持原有建筑的外部造型、风貌特征；（二）保障结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施；（三）转让、出租、出借时，告知受让人、承租人、使用人保护责任；（四）法律、法规规定的其他保护责任。
逐项履行核对
-/
def check_2028b2c6187d_30 : Rule := ⟨.duty, "区（市）县人民政府应当向历史建筑保护责任人下发告知书，明确告知下列保护责任：", ["按照保护规划、保护图则的要求，进行维护和修缮，保持原有建筑的外部造型、风貌特征", "保障结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施", "转让、出租、出借时，告知受让人、承租人、使用人保护责任", "法律、法规规定的其他保护责任"]⟩
theorem rule_2028b2c6187d_30 (e : Evidence) (k : Nat) (s : String) (h : check_2028b2c6187d_30.items[k]? = some s) :
    (review check_2028b2c6187d_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2028b2c6187d_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2028b2c6187d_30 e k s h, applicable check_2028b2c6187d_30 e k s h⟩
example : probes check_2028b2c6187d_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第二十四条（节选）　场内经营者享有下列权利：（一）依法成立商会或者加入行业协会；（二）拒绝无法律、法规依据的监督检查；（三）拒绝各种形式的乱摊派、无法律法规依据的收费；（四）要求有关行政管理部门依法履行监督职责；（五）要求市场开办者提供或者保证用水、用电、通风、公共卫生等必要的经营条件。
逐项权利核对
-/
def check_ba7d9dd75abb_24 : Rule := ⟨.right, "场内经营者享有下列权利：", ["依法成立商会或者加入行业协会", "拒绝无法律、法规依据的监督检查", "拒绝各种形式的乱摊派、无法律法规依据的收费", "要求有关行政管理部门依法履行监督职责", "要求市场开办者提供或者保证用水、用电、通风、公共卫生等必要的经营条件"]⟩
theorem rule_ba7d9dd75abb_24 (e : Evidence) (k : Nat) (s : String) (h : check_ba7d9dd75abb_24.items[k]? = some s) :
    (review check_ba7d9dd75abb_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ba7d9dd75abb_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ba7d9dd75abb_24 e k s h, applicable check_ba7d9dd75abb_24 e k s h⟩
example : probes check_ba7d9dd75abb_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四十六条（节选）　环境卫生主管部门实施监督检查时，有权采取下列措施：（一）查阅复制有关文件和资料；（二）要求被检查的单位和个人就有关问题做出说明；（三）进入现场开展检查；（四）责令有关单位和个人改正违法行为。
逐项权利核对
-/
def check_48e1b85af5a7_46 : Rule := ⟨.right, "环境卫生主管部门实施监督检查时，有权采取下列措施：", ["查阅复制有关文件和资料", "要求被检查的单位和个人就有关问题做出说明", "进入现场开展检查", "责令有关单位和个人改正违法行为"]⟩
theorem rule_48e1b85af5a7_46 (e : Evidence) (k : Nat) (s : String) (h : check_48e1b85af5a7_46.items[k]? = some s) :
    (review check_48e1b85af5a7_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_48e1b85af5a7_46 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_48e1b85af5a7_46 e k s h, applicable check_48e1b85af5a7_46 e k s h⟩
example : probes check_48e1b85af5a7_46 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第十四条（节选）　教育督导机构和督学在教育督导活动中，可以行使下列职权：（一）要求被督导单位对督导内容自查自评，报告情况，提供相关资料；（二）列席被督导单位有关会议，参加教育、教学活动，对被督导单位进行检查；（三）向有关单位和个人调查有关情况；（四）法律、法规规定的其他职权。
逐项职权核对
-/
def check_d7e5847b1a5c_14 : Rule := ⟨.power, "教育督导机构和督学在教育督导活动中，可以行使下列职权：", ["要求被督导单位对督导内容自查自评，报告情况，提供相关资料", "列席被督导单位有关会议，参加教育、教学活动，对被督导单位进行检查", "向有关单位和个人调查有关情况", "法律、法规规定的其他职权"]⟩
theorem rule_d7e5847b1a5c_14 (e : Evidence) (k : Nat) (s : String) (h : check_d7e5847b1a5c_14.items[k]? = some s) :
    (review check_d7e5847b1a5c_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d7e5847b1a5c_14 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_d7e5847b1a5c_14 e k s h, applicable check_d7e5847b1a5c_14 e k s h⟩
example : probes check_d7e5847b1a5c_14 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

end LocalLaw.Supplement
