import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第九条（节选）　未经验收或者验收不合格的，不得投入使用。
分句条件禁止
-/
def check_7c72b167ed04_9 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入使用", ""⟩
theorem rule_7c72b167ed04_9 (e) :
    evaluate check_7c72b167ed04_9 e = .opposed ↔ Violated check_7c72b167ed04_9 e :=
  conflict_iff _ _
example : tests check_7c72b167ed04_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十一条（节选）　因工程建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当报经城市规划行政主管部门和城市供水行政主管部门批准，并采取相应的补救措施。
条件下的两项义务
-/
def check_7c72b167ed04_11 : Branch := ⟨.dd, "因工程建设确需改装、拆除或者迁移城市公共供水设施的", "建设单位", "报经城市规划行政主管部门和城市供水行政主管部门批准", "采取相应的补救措施"⟩
theorem rule_7c72b167ed04_11 (e) :
    evaluate check_7c72b167ed04_11 e = .opposed ↔ Violated check_7c72b167ed04_11 e :=
  conflict_iff _ _
example : tests check_7c72b167ed04_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十九条（节选）　城市市政、园林绿化、环境卫生等公共设施使用城市供水的，应当以表计量，按价收费。
分句条件义务
-/
def check_7c72b167ed04_19 : Branch := ⟨.d, "城市市政、园林绿化、环境卫生等公共设施使用城市供水的", "", "以表计量，按价收费", ""⟩
theorem rule_7c72b167ed04_19 (e) :
    evaluate check_7c72b167ed04_19 e = .opposed ↔ Violated check_7c72b167ed04_19 e :=
  conflict_iff _ _
example : tests check_7c72b167ed04_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第九条（节选）　以举牌、摆牌、游走、流动、散发等形式发布户外广告的，不得影响社会公共秩序和安全，不得干扰他人正常生产和生活。
条件下的两项禁止
-/
def check_966d6c2c0b57_9 : Branch := ⟨.bb, "以举牌、摆牌、游走、流动、散发等形式发布户外广告的", "", "影响社会公共秩序和安全", "干扰他人正常生产和生活"⟩
theorem rule_966d6c2c0b57_9 (e) :
    evaluate check_966d6c2c0b57_9 e = .opposed ↔ Violated check_966d6c2c0b57_9 e :=
  conflict_iff _ _
example : tests check_966d6c2c0b57_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第二十条（节选）　城市管理行政主管部门发现户外广告和招牌存在重大安全隐患的，应当采取紧急安全保障措施，并及时通知设置人。
条件下的两项义务
-/
def check_966d6c2c0b57_20 : Branch := ⟨.dd, "城市管理行政主管部门发现户外广告和招牌存在重大安全隐患的", "", "采取紧急安全保障措施", "及时通知设置人"⟩
theorem rule_966d6c2c0b57_20 (e) :
    evaluate check_966d6c2c0b57_20 e = .opposed ↔ Violated check_966d6c2c0b57_20 e :=
  conflict_iff _ _
example : tests check_966d6c2c0b57_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十四条（节选）　责任人发现责任区内有破坏环境卫生设施和环境卫生行为的，应当予以劝阻、制止,或者向城市市容和环境卫生行政主管部门反映。
分句条件义务
-/
def check_042c20f82110_14 : Branch := ⟨.d, "责任人发现责任区内有破坏环境卫生设施和环境卫生行为的", "", "予以劝阻、制止,或者向城市市容和环境卫生行政主管部门反映", ""⟩
theorem rule_042c20f82110_14 (e) :
    evaluate check_042c20f82110_14 e = .opposed ↔ Violated check_042c20f82110_14 e :=
  conflict_iff _ _
example : tests check_042c20f82110_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第六条（节选）　调整相对集中行政处罚权的，应当依法履行相关程序。
分句条件义务
-/
def check_081176c8c6fd_6 : Branch := ⟨.d, "调整相对集中行政处罚权的", "", "依法履行相关程序", ""⟩
theorem rule_081176c8c6fd_6 (e) :
    evaluate check_081176c8c6fd_6 e = .opposed ↔ Violated check_081176c8c6fd_6 e :=
  conflict_iff _ _
example : tests check_081176c8c6fd_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第十六条（节选）　无法直接送达的，应当依照《中华人民共和国民事诉讼法》的有关规定送达。
分句条件义务
-/
def check_081176c8c6fd_16 : Branch := ⟨.d, "无法直接送达的", "", "依照《中华人民共和国民事诉讼法》的有关规定送达", ""⟩
theorem rule_081176c8c6fd_16 (e) :
    evaluate check_081176c8c6fd_16 e = .opposed ↔ Violated check_081176c8c6fd_16 e :=
  conflict_iff _ _
example : tests check_081176c8c6fd_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第十八条（节选）　供电、供热、供气、电信、交通、给排水及其他城市基础设施建设项目可能影响城市绿化的，建设单位应当在设计、施工前，会同绿地管理责任单位确定保护措施。
分句条件义务
-/
def check_a3f9aa505df8_18 : Branch := ⟨.d, "供电、供热、供气、电信、交通、给排水及其他城市基础设施建设项目可能影响城市绿化的", "建设单位", "在设计、施工前，会同绿地管理责任单位确定保护措施", ""⟩
theorem rule_a3f9aa505df8_18 (e) :
    evaluate check_a3f9aa505df8_18 e = .opposed ↔ Violated check_a3f9aa505df8_18 e :=
  conflict_iff _ _
example : tests check_a3f9aa505df8_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第二十条（节选）　在城市公共绿地内开设商业、服务摊点的，应当在绿地管理责任单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的有关规定。
条件下的两项义务
-/
def check_a3f9aa505df8_20 : Branch := ⟨.dd, "在城市公共绿地内开设商业、服务摊点的", "", "在绿地管理责任单位指定的地点从事经营活动", "遵守公共绿地和市场监督管理的有关规定"⟩
theorem rule_a3f9aa505df8_20 (e) :
    evaluate check_a3f9aa505df8_20 e = .opposed ↔ Violated check_a3f9aa505df8_20 e :=
  conflict_iff _ _
example : tests check_a3f9aa505df8_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_d42ab9f75bbe_11 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_d42ab9f75bbe_11 (e) :
    evaluate check_d42ab9f75bbe_11 e = .opposed ↔ Violated check_d42ab9f75bbe_11 e :=
  conflict_iff _ _
example : tests check_d42ab9f75bbe_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十二条（节选）　需要延长施工期限的，应当依照有关规定办理延期手续；
分句条件义务
-/
def check_d42ab9f75bbe_22 : Branch := ⟨.d, "需要延长施工期限的", "", "依照有关规定办理延期手续", ""⟩
theorem rule_d42ab9f75bbe_22 (e) :
    evaluate check_d42ab9f75bbe_22 e = .opposed ↔ Violated check_d42ab9f75bbe_22 e :=
  conflict_iff _ _
example : tests check_d42ab9f75bbe_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第十七条（节选）　利用杨靖宇将军殉国地拍摄影视作品的，应当经有关部门同意，并在工作人员引导监督下进行。
条件下的两项义务
-/
def check_a37af1cb31b6_17 : Branch := ⟨.dd, "利用杨靖宇将军殉国地拍摄影视作品的", "", "经有关部门同意", "在工作人员引导监督下进行"⟩
theorem rule_a37af1cb31b6_17 (e) :
    evaluate check_a37af1cb31b6_17 e = .opposed ↔ Violated check_a37af1cb31b6_17 e :=
  conflict_iff _ _
example : tests check_a37af1cb31b6_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文节选
第十三条（节选）　对不听劝阻的，应当向公安机关报告。
分句条件义务
-/
def check_847742aa417b_13 : Branch := ⟨.d, "对不听劝阻的", "", "向公安机关报告", ""⟩
theorem rule_847742aa417b_13 (e) :
    evaluate check_847742aa417b_13 e = .opposed ↔ Violated check_847742aa417b_13 e :=
  conflict_iff _ _
example : tests check_847742aa417b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第十七条（节选）　利用石人血泪山拍摄影视作品的，应当经有关部门同意，并在工作人员引导监督下进行。
条件下的两项义务
-/
def check_97fb5d52596e_17 : Branch := ⟨.dd, "利用石人血泪山拍摄影视作品的", "", "经有关部门同意", "在工作人员引导监督下进行"⟩
theorem rule_97fb5d52596e_17 (e) :
    evaluate check_97fb5d52596e_17 e = .opposed ↔ Violated check_97fb5d52596e_17 e :=
  conflict_iff _ _
example : tests check_97fb5d52596e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
