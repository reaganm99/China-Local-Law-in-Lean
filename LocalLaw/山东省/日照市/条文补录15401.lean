import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十六条（节选）　城市建成区内河道及河流沿线、道路沿线、公共区域、临时闲置土地及其他裸露地面，应当由下列单位或者个人采取绿化、硬化、遮盖或者透水铺装等方法防治扬尘污染：（一）国有土地由使用人或者管理人负责；（二）没有使用人或者管理人的国有土地，由市、县（区）人民政府确定的部门负责；（三）城市建成区内的集体土地，由所有人或者使用人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0246cfbb068a_36 : Rule :=
  ⟨"城市建成区内河道及河流沿线、道路沿线、公共区域、临时闲置土地及其他裸露地面，应当由下列单位或者个人采取绿化、硬化、遮盖或者透水铺装等方法防治扬尘污染：", .candidate, ["国有土地由使用人或者管理人负责", "没有使用人或者管理人的国有土地，由市、县（区）人民政府确定的部门负责", "城市建成区内的集体土地，由所有人或者使用人负责"]⟩
theorem rule_0246cfbb068a_36 (e : Evidence) :
    confirmed check_0246cfbb068a_36 e = true ↔ e.sameCase = true ∧ e.common check_0246cfbb068a_36.head = .yes ∧
      (∃ s ∈ check_0246cfbb068a_36.items, matched check_0246cfbb068a_36 e s = true) ∧
      (requiresAll check_0246cfbb068a_36.mode = true → ∀ s ∈ check_0246cfbb068a_36.items, accounted check_0246cfbb068a_36 e s = true) :=
  confirmed_iff check_0246cfbb068a_36 e
set_option maxRecDepth 4096 in
example : tests check_0246cfbb068a_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十四条（节选）　港口经营人应当按照相关技术规范对其负责的港口基础设施进行维护，按照下列规定测量港池、泊位水深，并将测量结果和水深资料报送海事管理机构：（一）回淤或者冲刷较严重的港池、泊位，危险品泊位每六个月至少进行一次测量；（二）其他港池、泊位每十二个月至少进行一次测量。
连续编号分项核对·列举事项的分项归属
-/
def check_7d936bc43c44_14 : Rule :=
  ⟨"港口经营人应当按照相关技术规范对其负责的港口基础设施进行维护，按照下列规定测量港池、泊位水深，并将测量结果和水深资料报送海事管理机构：", .candidate, ["回淤或者冲刷较严重的港池、泊位，危险品泊位每六个月至少进行一次测量", "其他港池、泊位每十二个月至少进行一次测量"]⟩
theorem rule_7d936bc43c44_14 (e : Evidence) :
    confirmed check_7d936bc43c44_14 e = true ↔ e.sameCase = true ∧ e.common check_7d936bc43c44_14.head = .yes ∧
      (∃ s ∈ check_7d936bc43c44_14.items, matched check_7d936bc43c44_14 e s = true) ∧
      (requiresAll check_7d936bc43c44_14.mode = true → ∀ s ∈ check_7d936bc43c44_14.items, accounted check_7d936bc43c44_14 e s = true) :=
  confirmed_iff check_7d936bc43c44_14 e
set_option maxRecDepth 4096 in
example : tests check_7d936bc43c44_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第七十二条（节选）　乡镇人民政府、街道办事处应当组织业主、业主委员会、物业服务人、物业主管部门、公安派出所、村民委员会或者居民委员会、综合行政执法、专业经营单位等方面代表协调解决下列问题：（一）业主委员会不依法履行职责的问题；（二）业主委员会换届过程中出现的问题；（三）履行物业服务合同中出现的重大问题；（四）提前终止物业服务合同的问题；（五）物业服务人在退出和交接过程中出现的问题；（六）物业管理与相关专业经营单位协调和配合的问题；（七）需要协调解决的其他物业管理事项。
连续编号分项核对·列举事项的分项归属
-/
def check_72c390d7a7aa_72 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当组织业主、业主委员会、物业服务人、物业主管部门、公安派出所、村民委员会或者居民委员会、综合行政执法、专业经营单位等方面代表协调解决下列问题：", .candidate, ["业主委员会不依法履行职责的问题", "业主委员会换届过程中出现的问题", "履行物业服务合同中出现的重大问题", "提前终止物业服务合同的问题", "物业服务人在退出和交接过程中出现的问题", "物业管理与相关专业经营单位协调和配合的问题", "需要协调解决的其他物业管理事项"]⟩
theorem rule_72c390d7a7aa_72 (e : Evidence) :
    confirmed check_72c390d7a7aa_72 e = true ↔ e.sameCase = true ∧ e.common check_72c390d7a7aa_72.head = .yes ∧
      (∃ s ∈ check_72c390d7a7aa_72.items, matched check_72c390d7a7aa_72 e s = true) ∧
      (requiresAll check_72c390d7a7aa_72.mode = true → ∀ s ∈ check_72c390d7a7aa_72.items, accounted check_72c390d7a7aa_72 e s = true) :=
  confirmed_iff check_72c390d7a7aa_72 e
set_option maxRecDepth 4096 in
example : tests check_72c390d7a7aa_72 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
