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

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第八条（节选）　已建成居民住宅区配套健身设施未达到标准的，县（市、区）人民政府应当以社区为单位，通过购置、置换、租赁等方式统筹配置。
分句条件义务
-/
def check_fa5b38d0eb39_8 : Branch := ⟨.d, "已建成居民住宅区配套健身设施未达到标准的", "县（市、区）人民政府", "以社区为单位，通过购置、置换、租赁等方式统筹配置", ""⟩
theorem rule_fa5b38d0eb39_8 (e) :
    evaluate check_fa5b38d0eb39_8 e = .opposed ↔ Violated check_fa5b38d0eb39_8 e :=
  conflict_iff _ _
example : tests check_fa5b38d0eb39_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第十条（节选）　对符合准养登记条件的，养犬主管部门应当当场核发养犬准养登记证明和犬牌，并对犬只植入电子身份标识；
条件下的两项义务
-/
def check_9afbb6882797_10 : Branch := ⟨.dd, "对符合准养登记条件的", "养犬主管部门", "当场核发养犬准养登记证明和犬牌", "对犬只植入电子身份标识"⟩
theorem rule_9afbb6882797_10 (e) :
    evaluate check_9afbb6882797_10 e = .opposed ↔ Violated check_9afbb6882797_10 e :=
  conflict_iff _ _
example : tests check_9afbb6882797_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第十一条（节选）　单位和个人应当配合网格化服务管理工作，不得阻碍网格化服务管理人员依法履行职责。
义务与禁止
-/
def check_e11cdba5adc5_11 : Branch := ⟨.db, "", "单位和个人", "配合网格化服务管理工作", "阻碍网格化服务管理人员依法履行职责"⟩
theorem rule_e11cdba5adc5_11 (e) :
    evaluate check_e11cdba5adc5_11 e = .opposed ↔ Violated check_e11cdba5adc5_11 e :=
  conflict_iff _ _
example : tests check_e11cdba5adc5_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第十四条（节选）　投诉举报不实的，应当通过适当形式在一定范围内澄清事实，消除影响。
分句条件义务
-/
def check_e11cdba5adc5_14 : Branch := ⟨.d, "投诉举报不实的", "", "通过适当形式在一定范围内澄清事实，消除影响", ""⟩
theorem rule_e11cdba5adc5_14 (e) :
    evaluate check_e11cdba5adc5_14 e = .opposed ↔ Violated check_e11cdba5adc5_14 e :=
  conflict_iff _ _
example : tests check_e11cdba5adc5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门对银行业金融机构和地方金融组织给予支持的，应当将科创金融促进举措及成效、为科创企业提供中长期资金支持情况作为重要指标，通过加大权重等方式予以激励。
分句条件义务
-/
def check_5af9795e48ed_12 : Branch := ⟨.d, "市、县（市、区）人民政府及其有关部门对银行业金融机构和地方金融组织给予支持的", "", "将科创金融促进举措及成效、为科创企业提供中长期资金支持情况作为重要指标，通过加大权重等方式予以激励", ""⟩
theorem rule_5af9795e48ed_12 (e) :
    evaluate check_5af9795e48ed_12 e = .opposed ↔ Violated check_5af9795e48ed_12 e :=
  conflict_iff _ _
example : tests check_5af9795e48ed_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第八条（节选）　各级人民政府及其有关部门接到举报后，应当及时处理；
分句条件义务
-/
def check_29dd184984ab_8 : Branch := ⟨.d, "各级人民政府及其有关部门接到举报后", "", "及时处理", ""⟩
theorem rule_29dd184984ab_8 (e) :
    evaluate check_29dd184984ab_8 e = .opposed ↔ Violated check_29dd184984ab_8 e :=
  conflict_iff _ _
example : tests check_29dd184984ab_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第九条（节选）　需要办理审批手续的，应当依法办理；
分句条件义务
-/
def check_91d68ef1e1d6_9 : Branch := ⟨.d, "需要办理审批手续的", "", "依法办理", ""⟩
theorem rule_91d68ef1e1d6_9 (e) :
    evaluate check_91d68ef1e1d6_9 e = .opposed ↔ Violated check_91d68ef1e1d6_9 e :=
  conflict_iff _ _
example : tests check_91d68ef1e1d6_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十一条（节选）　在西塘古镇核心保护范围内设置户外广告、店铺招牌等设施设备的，应当符合古镇户外设施设备设置导则的要求，并与古镇历史风貌相协调。
条件下的两项义务
-/
def check_91d68ef1e1d6_11 : Branch := ⟨.dd, "在西塘古镇核心保护范围内设置户外广告、店铺招牌等设施设备的", "", "符合古镇户外设施设备设置导则的要求", "与古镇历史风貌相协调"⟩
theorem rule_91d68ef1e1d6_11 (e) :
    evaluate check_91d68ef1e1d6_11 e = .opposed ↔ Violated check_91d68ef1e1d6_11 e :=
  conflict_iff _ _
example : tests check_91d68ef1e1d6_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
