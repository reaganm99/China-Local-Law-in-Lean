import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十二条（节选）　市、县（区）中心城区农贸市场周边二百米范围内，不得设置销售农产品、农副产品的临时摊点。
直接禁止行为
-/
def check_70c63090629f_12 : Rule := ⟨.direct, "市、县（区）中心城区农贸市场周边二百米范围内，", "", "设置销售农产品、农副产品的临时摊点"⟩
theorem rule_70c63090629f_12 (e : Evidence) :
    review check_70c63090629f_12 e = .conflict ↔ conflictFacts check_70c63090629f_12 e :=
  conflict_iff check_70c63090629f_12 e
example : tests check_70c63090629f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第八条（节选）　机关的办公区域，以及医疗卫生、文化教育等事业单位的办公、生产、教学、服务等公共区域禁止饲养犬只。
直接禁止行为
-/
def check_70207eab974d_8 : Rule := ⟨.direct, "机关的办公区域，以及医疗卫生、文化教育等事业单位的办公、生产、教学、服务等公共区域", "", "饲养犬只"⟩
theorem rule_70207eab974d_8 (e : Evidence) :
    review check_70207eab974d_8 e = .conflict ↔ conflictFacts check_70207eab974d_8 e :=
  conflict_iff check_70207eab974d_8 e
example : tests check_70207eab974d_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第十八条（节选）　禁止在核心保护区放养家禽家畜以及犬只。
直接禁止行为
-/
def check_ce885d2d1320_18 : Rule := ⟨.direct, "", "", "在核心保护区放养家禽家畜以及犬只"⟩
theorem rule_ce885d2d1320_18 (e : Evidence) :
    review check_ce885d2d1320_18 e = .conflict ↔ conflictFacts check_ce885d2d1320_18 e :=
  conflict_iff check_ce885d2d1320_18 e
example : tests check_ce885d2d1320_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十一条（节选）　禁止在龟石水库饮用水水源保护区内新种植轮伐期不足十年的用材林。
直接禁止行为
-/
def check_9547c38a30c2_11 : Rule := ⟨.direct, "", "", "在龟石水库饮用水水源保护区内新种植轮伐期不足十年的用材林"⟩
theorem rule_9547c38a30c2_11 (e : Evidence) :
    review check_9547c38a30c2_11 e = .conflict ↔ conflictFacts check_9547c38a30c2_11 e :=
  conflict_iff check_9547c38a30c2_11 e
example : tests check_9547c38a30c2_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
