import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第六条（节选）　历史文化名城保护委员会的议事制度由市人民政府制定。
制定编制主体
-/
def check_336cf44b95eb_6 : Rule := ⟨"历史文化名城保护委员会的议事制度", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_336cf44b95eb_6 (e : Evidence) :
    review check_336cf44b95eb_6 e = .missing ↔ gap check_336cf44b95eb_6 e :=
  gap_iff check_336cf44b95eb_6 e
example : tests check_336cf44b95eb_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第十五条（节选）　历史文化名城保护规划由市人民政府组织编制，
组织实施主体
-/
def check_336cf44b95eb_15 : Rule := ⟨"历史文化名城保护规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_336cf44b95eb_15 (e : Evidence) :
    review check_336cf44b95eb_15 e = .missing ↔ gap check_336cf44b95eb_15 e :=
  gap_iff check_336cf44b95eb_15 e
example : tests check_336cf44b95eb_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十三条（节选）　彩灯传统制作技艺代表人评审认定管理办法由市人民政府文化主管部门制定。
制定编制主体
-/
def check_0c4a4018ba94_13 : Rule := ⟨"彩灯传统制作技艺代表人评审认定管理办法", "市人民政府文化主管部门", .prepare, "制定", false, false⟩
theorem rule_0c4a4018ba94_13 (e : Evidence) :
    review check_0c4a4018ba94_13 e = .missing ↔ gap check_0c4a4018ba94_13 e :=
  gap_iff check_0c4a4018ba94_13 e
example : tests check_0c4a4018ba94_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第二条（节选）　城市建成区以及其他实行城市化管理区域的具体范围由市、县级人民政府确定并向社会公布。
决定审批主体
-/
def check_fc82d0858a7d_2 : Rule := ⟨"城市建成区以及其他实行城市化管理区域的具体范围", "市、县级人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_fc82d0858a7d_2 (e : Evidence) :
    review check_fc82d0858a7d_2 e = .missing ↔ gap check_fc82d0858a7d_2 e :=
  gap_iff check_fc82d0858a7d_2 e
example : tests check_fc82d0858a7d_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第十条（节选）　利用城市道路、广场、公共空间等公共资源设置户外商业广告的，使用权通过公开招标、拍卖等公平竞争方式取得，具体办法由市人民政府制定。
制定编制主体
-/
def check_fc82d0858a7d_10 : Rule := ⟨"利用城市道路、广场、公共空间等公共资源设置户外商业广告的，使用权通过公开招标、拍卖等公平竞争方式取得，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_fc82d0858a7d_10 (e : Evidence) :
    review check_fc82d0858a7d_10 e = .missing ↔ gap check_fc82d0858a7d_10 e :=
  gap_iff check_fc82d0858a7d_10 e
example : tests check_fc82d0858a7d_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十二条（节选）　配建公共停车场补建的具体办法由市、县级人民政府制定。
制定编制主体
-/
def check_dea53478dd04_12 : Rule := ⟨"配建公共停车场补建的具体办法", "市、县级人民政府", .prepare, "制定", false, false⟩
theorem rule_dea53478dd04_12 (e : Evidence) :
    review check_dea53478dd04_12 e = .missing ↔ gap check_dea53478dd04_12 e :=
  gap_iff check_dea53478dd04_12 e
example : tests check_dea53478dd04_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
