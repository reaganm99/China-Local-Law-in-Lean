import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二十三条（节选）　严禁采用技术手段对胎儿进行性别鉴定。
直接禁止行为
-/
def check_9d360930a176_23 : Rule := ⟨.direct, "", "", "采用技术手段对胎儿进行性别鉴定"⟩
theorem rule_9d360930a176_23 (e : Evidence) :
    review check_9d360930a176_23 e = .conflict ↔ conflictFacts check_9d360930a176_23 e :=
  conflict_iff check_9d360930a176_23 e
example : tests check_9d360930a176_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十八条（节选）　禁止对道路交通安全违法行为当事人实行站岗执勤等变相处罚。
直接禁止行为
-/
def check_89eb25c392be_58 : Rule := ⟨.direct, "", "", "对道路交通安全违法行为当事人实行站岗执勤等变相处罚"⟩
theorem rule_89eb25c392be_58 (e : Evidence) :
    review check_89eb25c392be_58 e = .conflict ↔ conflictFacts check_89eb25c392be_58 e :=
  conflict_iff check_89eb25c392be_58 e
example : tests check_89eb25c392be_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第六十三条（节选）　禁止以单一罚款代替其他处罚。
直接禁止行为
-/
def check_89eb25c392be_63 : Rule := ⟨.direct, "", "", "以单一罚款代替其他处罚"⟩
theorem rule_89eb25c392be_63 (e : Evidence) :
    review check_89eb25c392be_63 e = .conflict ↔ conflictFacts check_89eb25c392be_63 e :=
  conflict_iff check_89eb25c392be_63 e
example : tests check_89eb25c392be_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十六条（节选）　已在户籍所在地、居住地或者从事村务和社区工作地登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_68b2532774be_16 : Rule := ⟨.direct, "已在户籍所在地、居住地或者从事村务和社区工作地登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_68b2532774be_16 (e : Evidence) :
    review check_68b2532774be_16 e = .conflict ↔ conflictFacts check_68b2532774be_16 e :=
  conflict_iff check_68b2532774be_16 e
example : tests check_68b2532774be_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十六条（节选）　禁止单机船舶在渠化河流、湖泊、水库以外的通航水域从事客渡运输。
直接禁止行为
-/
def check_5395ba9b949f_36 : Rule := ⟨.direct, "", "", "单机船舶在渠化河流、湖泊、水库以外的通航水域从事客渡运输"⟩
theorem rule_5395ba9b949f_36 (e : Evidence) :
    review check_5395ba9b949f_36 e = .conflict ↔ conflictFacts check_5395ba9b949f_36 e :=
  conflict_iff check_5395ba9b949f_36 e
example : tests check_5395ba9b949f_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
