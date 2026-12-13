import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十二条（节选）　未办结相关许可的项目完工后,不得组织验收和投入使用。
直接禁止行为
-/
def check_f25e31399f35_42 : Rule := ⟨.direct, "未办结相关许可的项目完工后,", "", "组织验收和投入使用"⟩
theorem rule_f25e31399f35_42 (e : Evidence) :
    review check_f25e31399f35_42 e = .conflict ↔ conflictFacts check_f25e31399f35_42 e :=
  conflict_iff check_f25e31399f35_42 e
example : tests check_f25e31399f35_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十七条（节选）　禁止生牛奶直接进入消费市场销售。
直接禁止行为
-/
def check_0256bb63654b_27 : Rule := ⟨.direct, "", "", "生牛奶直接进入消费市场销售"⟩
theorem rule_0256bb63654b_27 (e : Evidence) :
    review check_0256bb63654b_27 e = .conflict ↔ conflictFacts check_0256bb63654b_27 e :=
  conflict_iff check_0256bb63654b_27 e
example : tests check_0256bb63654b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十八条（节选）　严禁利用宗教活动妨碍义务教育的实施。
直接禁止行为
-/
def check_32b7abce4e02_28 : Rule := ⟨.direct, "", "", "利用宗教活动妨碍义务教育的实施"⟩
theorem rule_32b7abce4e02_28 (e : Evidence) :
    review check_32b7abce4e02_28 e = .conflict ↔ conflictFacts check_32b7abce4e02_28 e :=
  conflict_iff check_32b7abce4e02_28 e
example : tests check_32b7abce4e02_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十二条（节选）　禁止以语言、文字、图片、电子信息、身体动作等方式对妇女实施性骚扰。
直接禁止行为
-/
def check_2e9ac0e0265f_32 : Rule := ⟨.direct, "", "", "以语言、文字、图片、电子信息、身体动作等方式对妇女实施性骚扰"⟩
theorem rule_2e9ac0e0265f_32 (e : Evidence) :
    review check_2e9ac0e0265f_32 e = .conflict ↔ conflictFacts check_2e9ac0e0265f_32 e :=
  conflict_iff check_2e9ac0e0265f_32 e
example : tests check_2e9ac0e0265f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十三条（节选）　禁止新建、扩建或改建。
直接禁止行为
-/
def check_68dcd8146f67_13 : Rule := ⟨.direct, "", "", "新建、扩建或改建"⟩
theorem rule_68dcd8146f67_13 (e : Evidence) :
    review check_68dcd8146f67_13 e = .conflict ↔ conflictFacts check_68dcd8146f67_13 e :=
  conflict_iff check_68dcd8146f67_13 e
example : tests check_68dcd8146f67_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十九条（节选）　严禁采用技术手段对胎儿进行性别鉴定。
直接禁止行为
-/
def check_2faecfb8e650_19 : Rule := ⟨.direct, "", "", "采用技术手段对胎儿进行性别鉴定"⟩
theorem rule_2faecfb8e650_19 (e : Evidence) :
    review check_2faecfb8e650_19 e = .conflict ↔ conflictFacts check_2faecfb8e650_19 e :=
  conflict_iff check_2faecfb8e650_19 e
example : tests check_2faecfb8e650_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十四条（节选）　禁止在托幼园所、中小学校、少年宫、少儿活动中心等未成年人集中活动的场所内吸烟。
直接禁止行为
-/
def check_7ef417de5629_14 : Rule := ⟨.direct, "", "", "在托幼园所、中小学校、少年宫、少儿活动中心等未成年人集中活动的场所内吸烟"⟩
theorem rule_7ef417de5629_14 (e : Evidence) :
    review check_7ef417de5629_14 e = .conflict ↔ conflictFacts check_7ef417de5629_14 e :=
  conflict_iff check_7ef417de5629_14 e
example : tests check_7ef417de5629_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
