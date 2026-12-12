import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十三条（节选）　公民、法人和其他组织不得以歪曲、贬损、丑化、亵渎等方式使用伏羲文化资源。
直接禁止行为
-/
def check_ca3df2e419b8_23 : Rule := ⟨.direct, "公民、法人和其他组织", "", "以歪曲、贬损、丑化、亵渎等方式使用伏羲文化资源"⟩
theorem rule_ca3df2e419b8_23 (e : Evidence) :
    review check_ca3df2e419b8_23 e = .conflict ↔ conflictFacts check_ca3df2e419b8_23 e :=
  conflict_iff check_ca3df2e419b8_23 e
example : tests check_ca3df2e419b8_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第四条（节选）　禁止养犬区是指机关办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园等区域。
直接禁止行为
-/
def check_00d8551127d1_4 : Rule := ⟨.direct, "", "", "养犬区是指机关办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园等区域"⟩
theorem rule_00d8551127d1_4 (e : Evidence) :
    review check_00d8551127d1_4 e = .conflict ↔ conflictFacts check_00d8551127d1_4 e :=
  conflict_iff check_00d8551127d1_4 e
example : tests check_00d8551127d1_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第六条（节选）　严格管理区内不得饲养、繁殖、经营禁养犬。
直接禁止行为
-/
def check_00d8551127d1_6 : Rule := ⟨.direct, "严格管理区内", "", "饲养、繁殖、经营禁养犬"⟩
theorem rule_00d8551127d1_6 (e : Evidence) :
    review check_00d8551127d1_6 e = .conflict ↔ conflictFacts check_00d8551127d1_6 e :=
  conflict_iff check_00d8551127d1_6 e
example : tests check_00d8551127d1_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第三十二条（节选）　重大节日或者举办大型活动期间，养犬人不得携带犬只进入公安机关划定的犬只临时禁入区域。
直接禁止行为
-/
def check_00d8551127d1_32 : Rule := ⟨.direct, "重大节日或者举办大型活动期间，养犬人", "", "携带犬只进入公安机关划定的犬只临时禁入区域"⟩
theorem rule_00d8551127d1_32 (e : Evidence) :
    review check_00d8551127d1_32 e = .conflict ↔ conflictFacts check_00d8551127d1_32 e :=
  conflict_iff check_00d8551127d1_32 e
example : tests check_00d8551127d1_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第八条（节选）　公民、法人和其他组织合法所有的武山旋鼓舞资料、实物、场所和设施受法律保护，任何组织和个人不得侵占、损毁。
直接禁止行为
-/
def check_d69c52f8a0f0_8 : Rule := ⟨.direct, "公民、法人和其他组织合法所有的武山旋鼓舞资料、实物、场所和设施受法律保护，任何组织和个人", "", "侵占、损毁"⟩
theorem rule_d69c52f8a0f0_8 (e : Evidence) :
    review check_d69c52f8a0f0_8 e = .conflict ↔ conflictFacts check_d69c52f8a0f0_8 e :=
  conflict_iff check_d69c52f8a0f0_8 e
example : tests check_d69c52f8a0f0_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十五条（节选）　新建、改建和扩建项目不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_3391d8373615_15 : Rule := ⟨.direct, "新建、改建和扩建项目", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_3391d8373615_15 (e : Evidence) :
    review check_3391d8373615_15 e = .conflict ↔ conflictFacts check_3391d8373615_15 e :=
  conflict_iff check_3391d8373615_15 e
example : tests check_3391d8373615_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十八条（节选）　禁止取用深层地下水用于农业灌溉。
直接禁止行为
-/
def check_0deb042d1e21_38 : Rule := ⟨.direct, "", "", "取用深层地下水用于农业灌溉"⟩
theorem rule_0deb042d1e21_38 (e : Evidence) :
    review check_0deb042d1e21_38 e = .conflict ↔ conflictFacts check_0deb042d1e21_38 e :=
  conflict_iff check_0deb042d1e21_38 e
example : tests check_0deb042d1e21_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十二条（节选）　禁止在渭河流域禁采区和禁采期从事采砂活动。
直接禁止行为
-/
def check_0deb042d1e21_42 : Rule := ⟨.direct, "", "", "在渭河流域禁采区和禁采期从事采砂活动"⟩
theorem rule_0deb042d1e21_42 (e : Evidence) :
    review check_0deb042d1e21_42 e = .conflict ↔ conflictFacts check_0deb042d1e21_42 e :=
  conflict_iff check_0deb042d1e21_42 e
example : tests check_0deb042d1e21_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
