import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第三条（节选）　前山河流域协同保护应当坚持保护优先、合理利用、统筹协调、跨域联动、综合施策的原则，
并列原则核对
-/
def check_c3a431782db0_3 : Rule := ⟨.principles, "前山河流域协同保护", "坚持", "保护优先", ["合理利用", "统筹协调", "跨域联动", "综合施策"]⟩
theorem rule_c3a431782db0_3 (e : Evidence) :
    review check_c3a431782db0_3 e = .unmet ↔ gap check_c3a431782db0_3 e :=
  gap_iff check_c3a431782db0_3 e
example : tests check_c3a431782db0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第七条（节选）　市场监督管理应当遵循依法、公正、公开、高效和方便经营者、消费者的原则。
并列原则核对
-/
def check_301cf70e3713_7 : Rule := ⟨.principles, "市场监督管理", "遵循", "依法", ["公正", "公开", "高效和方便经营者", "消费者"]⟩
theorem rule_301cf70e3713_7 (e : Evidence) :
    review check_301cf70e3713_7 e = .unmet ↔ gap check_301cf70e3713_7 e :=
  gap_iff check_301cf70e3713_7 e
example : tests check_301cf70e3713_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第七条（节选）　珠海港港口总体规划应当符合国家和省的港口布局规划，
规划方案核对
-/
def check_4ad8bd349c7e_7 : Rule := ⟨.planning, "珠海港港口总体规划", "符合", "国家和省的港口布局规划", []⟩
theorem rule_4ad8bd349c7e_7 (e : Evidence) :
    review check_4ad8bd349c7e_7 e = .unmet ↔ gap check_4ad8bd349c7e_7 e :=
  gap_iff check_4ad8bd349c7e_7 e
example : tests check_4ad8bd349c7e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十三条（节选）　港口岸线的利用必须坚持统一规划、深水深用、综合开发的原则。
并列原则核对
-/
def check_4ad8bd349c7e_13 : Rule := ⟨.principles, "港口岸线的利用", "坚持", "统一规划", ["深水深用", "综合开发"]⟩
theorem rule_4ad8bd349c7e_13 (e : Evidence) :
    review check_4ad8bd349c7e_13 e = .unmet ↔ gap check_4ad8bd349c7e_13 e :=
  gap_iff check_4ad8bd349c7e_13 e
example : tests check_4ad8bd349c7e_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十五条（节选）　在港区内建设永久性建筑物、构筑物和设施必须符合珠海港港口总体规划和港区规划的要求，
规划方案核对
-/
def check_4ad8bd349c7e_15 : Rule := ⟨.planning, "在港区内建设永久性建筑物、构筑物和设施", "符合", "珠海港港口总体规划和港区规划的要求", []⟩
theorem rule_4ad8bd349c7e_15 (e : Evidence) :
    review check_4ad8bd349c7e_15 e = .unmet ↔ gap check_4ad8bd349c7e_15 e :=
  gap_iff check_4ad8bd349c7e_15 e
example : tests check_4ad8bd349c7e_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第七条（节选）　船员的任职必须符合国际有关公约和国家有关规定。
规定要求核对
-/
def check_0624062ffdf0_7 : Rule := ⟨.provisions, "船员的任职", "符合", "国际有关公约和国家有关规定", []⟩
theorem rule_0624062ffdf0_7 (e : Evidence) :
    review check_0624062ffdf0_7 e = .unmet ↔ gap check_0624062ffdf0_7 e :=
  gap_iff check_0624062ffdf0_7 e
example : tests check_0624062ffdf0_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十八条（节选）　船舶排放污染物，必须符合国际公约及国家的规定。
规定要求核对
-/
def check_0624062ffdf0_28 : Rule := ⟨.provisions, "船舶排放污染物，", "符合", "国际公约及国家的规定", []⟩
theorem rule_0624062ffdf0_28 (e : Evidence) :
    review check_0624062ffdf0_28 e = .unmet ↔ gap check_0624062ffdf0_28 e :=
  gap_iff check_0624062ffdf0_28 e
example : tests check_0624062ffdf0_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十九条（节选）　到港船舶排放压载水，应当遵守船舶污染物排放标准，
标准规范核对
-/
def check_0624062ffdf0_29 : Rule := ⟨.technical, "到港船舶排放压载水，", "遵守", "船舶污染物排放标准", []⟩
theorem rule_0624062ffdf0_29 (e : Evidence) :
    review check_0624062ffdf0_29 e = .unmet ↔ gap check_0624062ffdf0_29 e :=
  gap_iff check_0624062ffdf0_29 e
example : tests check_0624062ffdf0_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
