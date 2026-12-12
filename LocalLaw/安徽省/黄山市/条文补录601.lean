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

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第十一条（节选）　市、县（区）人民政府和有关部门应当严格落实全国统一的市场准入负面清单，不得另行制定市场准入性质的负面清单。
义务与禁止
-/
def check_8c9207a71c16_11 : Branch := ⟨.db, "", "市、县（区）人民政府和有关部门", "严格落实全国统一的市场准入负面清单", "另行制定市场准入性质的负面清单"⟩
theorem rule_8c9207a71c16_11 (e) :
    evaluate check_8c9207a71c16_11 e = .opposed ↔ Violated check_8c9207a71c16_11 e :=
  conflict_iff _ _
example : tests check_8c9207a71c16_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体受到的损失予以补偿。
条件下的两项义务
-/
def check_8c9207a71c16_20 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体受到的损失予以补偿"⟩
theorem rule_8c9207a71c16_20 (e) :
    evaluate check_8c9207a71c16_20 e = .opposed ↔ Violated check_8c9207a71c16_20 e :=
  conflict_iff _ _
example : tests check_8c9207a71c16_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十五条（节选）　申请人在规定时限内补齐材料、经审查符合法定要求的，应当作出决定。
分句条件义务
-/
def check_8c9207a71c16_25 : Branch := ⟨.d, "申请人在规定时限内补齐材料、经审查符合法定要求的", "", "作出决定", ""⟩
theorem rule_8c9207a71c16_25 (e) :
    evaluate check_8c9207a71c16_25 e = .opposed ↔ Violated check_8c9207a71c16_25 e :=
  conflict_iff _ _
example : tests check_8c9207a71c16_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第二十一条（节选）　农药经营者、农药使用者发现销售、使用的农药对农业、林业、人畜安全、农产品质量安全、生态环境等有严重危害或者较大风险的，应当立即停止销售、使用，并报告当地人民政府及有关部门。
条件下的两项义务
-/
def check_d8cbff785e51_21 : Branch := ⟨.dd, "农药经营者、农药使用者发现销售、使用的农药对农业、林业、人畜安全、农产品质量安全、生态环境等有严重危害或者较大风险的", "", "立即停止销售、使用", "报告当地人民政府及有关部门"⟩
theorem rule_d8cbff785e51_21 (e) :
    evaluate check_d8cbff785e51_21 e = .opposed ↔ Violated check_d8cbff785e51_21 e :=
  conflict_iff _ _
example : tests check_d8cbff785e51_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十二条（节选）　餐饮经营者不得设置最低消费额，不得以包间费、开瓶费等方式变相设置最低消费额。
两项禁止
-/
def check_68630ddc37b0_12 : Branch := ⟨.bb, "", "餐饮经营者", "设置最低消费额", "以包间费、开瓶费等方式变相设置最低消费额"⟩
theorem rule_68630ddc37b0_12 (e) :
    evaluate check_68630ddc37b0_12 e = .opposed ↔ Violated check_68630ddc37b0_12 e :=
  conflict_iff _ _
example : tests check_68630ddc37b0_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十一条（节选）　市内国家综合档案馆等国家馆藏机构接受徽州文书档案捐赠的，应当向捐赠人颁发证书，并按照有关规定给予奖励。
条件下的两项义务
-/
def check_29a86f92f04e_11 : Branch := ⟨.dd, "市内国家综合档案馆等国家馆藏机构接受徽州文书档案捐赠的", "", "向捐赠人颁发证书", "按照有关规定给予奖励"⟩
theorem rule_29a86f92f04e_11 (e) :
    evaluate check_29a86f92f04e_11 e = .opposed ↔ Violated check_29a86f92f04e_11 e :=
  conflict_iff _ _
example : tests check_29a86f92f04e_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十二条（节选）　市内国家综合档案馆等国家馆藏机构接受徽州文书档案寄存的，应当与寄存人签订协议，并提供免费寄存服务。
条件下的两项义务
-/
def check_29a86f92f04e_12 : Branch := ⟨.dd, "市内国家综合档案馆等国家馆藏机构接受徽州文书档案寄存的", "", "与寄存人签订协议", "提供免费寄存服务"⟩
theorem rule_29a86f92f04e_12 (e) :
    evaluate check_29a86f92f04e_12 e = .opposed ↔ Violated check_29a86f92f04e_12 e :=
  conflict_iff _ _
example : tests check_29a86f92f04e_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第二十六条（节选）　接待未成年人入住或者接待未成年人和成年人共同入住时，应当询问父母或者其他监护人的联系方式、入住人员的身份关系等有关情况；
分句条件义务
-/
def check_2b9aee0fd7bf_26 : Branch := ⟨.d, "接待未成年人入住或者接待未成年人和成年人共同入住时", "", "询问父母或者其他监护人的联系方式、入住人员的身份关系等有关情况", ""⟩
theorem rule_2b9aee0fd7bf_26 (e) :
    evaluate check_2b9aee0fd7bf_26 e = .opposed ↔ Violated check_2b9aee0fd7bf_26 e :=
  conflict_iff _ _
example : tests check_2b9aee0fd7bf_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
