import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文节选
第四条（节选）　鼓励会仙湿地公园涉及的村民委员会结合当地实际，组织村民制定和完善村规民约，保护湿地资源。
政策表述与事项
-/
def check_1cfadcd1bf7d_4 : Rule := ⟨"", [.encourage], .none, "会仙湿地公园涉及的村民委员会结合当地实际，组织村民制定和完善村规民约，保护湿地资源"⟩
theorem rule_1cfadcd1bf7d_4 (e : Evidence) (cs : List Claim) :
    review check_1cfadcd1bf7d_4 e cs = .matchesText ↔ applies check_1cfadcd1bf7d_4 e cs :=
  matches_iff check_1cfadcd1bf7d_4 e cs
example : tests check_1cfadcd1bf7d_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十二条（节选）　鼓励开展田园综合体、农业公园、农业特色小镇等生态循环农业项目建设和农业发展新模式探索与推广应用，培育喀斯特田园景观资源。
政策表述与事项
-/
def check_1b515a7a18f3_22 : Rule := ⟨"", [.encourage], .none, "开展田园综合体、农业公园、农业特色小镇等生态循环农业项目建设和农业发展新模式探索与推广应用，培育喀斯特田园景观资源"⟩
theorem rule_1b515a7a18f3_22 (e : Evidence) (cs : List Claim) :
    review check_1b515a7a18f3_22 e cs = .matchesText ↔ applies check_1b515a7a18f3_22 e cs :=
  matches_iff check_1b515a7a18f3_22 e cs
example : tests check_1b515a7a18f3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第十八条（节选）　鼓励具备条件的产业园区建立专班服务、专员跟进等机制，及时协调解决市场主体办事过程中遇到的疑难事项和复杂问题。
政策表述与资格
-/
def check_52a04dfa5f88_18 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "产业园区建立专班服务、专员跟进等机制，及时协调解决市场主体办事过程中遇到的疑难事项和复杂问题"⟩
theorem rule_52a04dfa5f88_18 (e : Evidence) (cs : List Claim) :
    review check_52a04dfa5f88_18 e cs = .matchesText ↔ applies check_52a04dfa5f88_18 e cs :=
  matches_iff check_52a04dfa5f88_18 e cs
example : tests check_52a04dfa5f88_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第八条（节选）　鼓励和支持桂林米粉产业生产经营者制定严于国家标准和地方标准的企业标准，进行质量管理体系认证、食品安全管理体系认证以及绿色食品、有机产品等认证，提高桂林米粉质量和管理水平。
政策表述与事项
-/
def check_5b2b4ccb410b_8 : Rule := ⟨"", [.encourage, .support], .none, "桂林米粉产业生产经营者制定严于国家标准和地方标准的企业标准，进行质量管理体系认证、食品安全管理体系认证以及绿色食品、有机产品等认证，提高桂林米粉质量和管理水平"⟩
theorem rule_5b2b4ccb410b_8 (e : Evidence) (cs : List Claim) :
    review check_5b2b4ccb410b_8 e cs = .matchesText ↔ applies check_5b2b4ccb410b_8 e cs :=
  matches_iff check_5b2b4ccb410b_8 e cs
example : tests check_5b2b4ccb410b_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十三条（节选）　鼓励和引导银行、保险等金融机构开发和创新适合桂林米粉产业发展的金融产品和服务。
政策表述与事项
-/
def check_5b2b4ccb410b_23 : Rule := ⟨"", [.encourage, .guide], .none, "银行、保险等金融机构开发和创新适合桂林米粉产业发展的金融产品和服务"⟩
theorem rule_5b2b4ccb410b_23 (e : Evidence) (cs : List Claim) :
    review check_5b2b4ccb410b_23 e cs = .matchesText ↔ applies check_5b2b4ccb410b_23 e cs :=
  matches_iff check_5b2b4ccb410b_23 e cs
example : tests check_5b2b4ccb410b_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第七条（节选）　鼓励单位和个人参与烈士保护工作和帮扶失散红军及其遗属等公益活动，成绩突出的，依照国家和自治区的规定给予表彰。
政策表述与事项
-/
def check_dc4a1faa0598_7 : Rule := ⟨"", [.encourage], .none, "单位和个人参与烈士保护工作和帮扶失散红军及其遗属等公益活动，成绩突出的，依照国家和自治区的规定给予表彰"⟩
theorem rule_dc4a1faa0598_7 (e : Evidence) (cs : List Claim) :
    review check_dc4a1faa0598_7 e cs = .matchesText ↔ applies check_dc4a1faa0598_7 e cs :=
  matches_iff check_dc4a1faa0598_7 e cs
example : tests check_dc4a1faa0598_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第七条（节选）　鼓励青狮潭水库饮用水水源保护区内的村民委员会结合当地实际，组织村民制定和完善村规民约，保护饮用水水源。
政策表述与事项
-/
def check_d6a1c16629ae_7 : Rule := ⟨"", [.encourage], .none, "青狮潭水库饮用水水源保护区内的村民委员会结合当地实际，组织村民制定和完善村规民约，保护饮用水水源"⟩
theorem rule_d6a1c16629ae_7 (e : Evidence) (cs : List Claim) :
    review check_d6a1c16629ae_7 e cs = .matchesText ↔ applies check_d6a1c16629ae_7 e cs :=
  matches_iff check_d6a1c16629ae_7 e cs
example : tests check_d6a1c16629ae_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
