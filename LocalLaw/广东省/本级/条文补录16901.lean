import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第五条（节选）　土地权属纠纷实行地域管辖、分级调处：（一）个人与个人之间、个人与单位之间的土地使用权纠纷由乡（镇）或者县级人民政府调处。（二）单位与单位之间的土地权属纠纷，由争议土地所在地的县级以上人民政府调处。
按共同前提逐项核对前两项归属
-/
def check_b7e614c390f1_5 : Rule :=
  ⟨"土地权属纠纷实行地域管辖、分级调处", .member, "个人与个人之间、个人与单位之间的土地使用权纠纷由乡（镇）或者县级人民政府调处", "单位与单位之间的土地权属纠纷，由争议土地所在地的县级以上人民政府调处"⟩
theorem rule_b7e614c390f1_5 (e : Evidence) (i : Position) :
    review check_b7e614c390f1_5 e i = .listed ↔
    e.applies check_b7e614c390f1_5 i (words check_b7e614c390f1_5 i) = .yes ∧
    e.fact check_b7e614c390f1_5 i (words check_b7e614c390f1_5 i) = .yes :=
  positive_iff check_b7e614c390f1_5 e i
example : tests check_b7e614c390f1_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第十一条（节选）　职工符合本条例第九条、第十条的规定，但是有下列情形之一的，不得认定为工伤或者视同工伤：（一）故意犯罪的；（二）醉酒或者吸毒的；
按共同前提逐项核对前两项归属
-/
def check_bc79c915c2e6_11 : Rule :=
  ⟨"职工符合本条例第九条、第十条的规定，但是有下列情形之一的，不得认定为工伤或者视同工伤", .member, "故意犯罪的", "醉酒或者吸毒的"⟩
theorem rule_bc79c915c2e6_11 (e : Evidence) (i : Position) :
    review check_bc79c915c2e6_11 e i = .listed ↔
    e.applies check_bc79c915c2e6_11 i (words check_bc79c915c2e6_11 i) = .yes ∧
    e.fact check_bc79c915c2e6_11 i (words check_bc79c915c2e6_11 i) = .yes :=
  positive_iff check_bc79c915c2e6_11 e i
example : tests check_bc79c915c2e6_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第二十七条（节选）　任何单位和个人不得有下列经营行为：（一）向未依法取得相应经营资质的单位或者个人提供用于经营的瓶装燃气；（二）未依法取得危险化学品经营许可证从事瓶装危险化学品经营；
按共同前提逐项核对前两项归属
-/
def check_77abbe477540_27 : Rule :=
  ⟨"任何单位和个人不得有下列经营行为", .member, "向未依法取得相应经营资质的单位或者个人提供用于经营的瓶装燃气", "未依法取得危险化学品经营许可证从事瓶装危险化学品经营"⟩
theorem rule_77abbe477540_27 (e : Evidence) (i : Position) :
    review check_77abbe477540_27 e i = .listed ↔
    e.applies check_77abbe477540_27 i (words check_77abbe477540_27 i) = .yes ∧
    e.fact check_77abbe477540_27 i (words check_77abbe477540_27 i) = .yes :=
  positive_iff check_77abbe477540_27 e i
example : tests check_77abbe477540_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十七条（节选）　下列建设用地土地使用权拟收回、转让或者用途拟变更为住宅以及商业、幼儿园、学校、医院、疗养院、养老院等用地的，土地使用权人应当依法开展土壤污染状况调查和风险评估：（一）有色金属矿采选、有色金属冶炼、石油加工、化工、焦化、电镀、制革、医药制造、铅酸蓄电池制造、废旧电子拆解、危险废物处置和危险化学品生产、储存、使用等行业企业用地；（二）火力发电、燃气生产和供应、垃圾填埋场、垃圾焚烧厂和污泥处理处置等用地；
按共同前提逐项核对前两项归属
-/
def check_64dad8361302_17 : Rule :=
  ⟨"下列建设用地土地使用权拟收回、转让或者用途拟变更为住宅以及商业、幼儿园、学校、医院、疗养院、养老院等用地的，土地使用权人应当依法开展土壤污染状况调查和风险评估", .member, "有色金属矿采选、有色金属冶炼、石油加工、化工、焦化、电镀、制革、医药制造、铅酸蓄电池制造、废旧电子拆解、危险废物处置和危险化学品生产、储存、使用等行业企业用地", "火力发电、燃气生产和供应、垃圾填埋场、垃圾焚烧厂和污泥处理处置等用地"⟩
theorem rule_64dad8361302_17 (e : Evidence) (i : Position) :
    review check_64dad8361302_17 e i = .listed ↔
    e.applies check_64dad8361302_17 i (words check_64dad8361302_17 i) = .yes ∧
    e.fact check_64dad8361302_17 i (words check_64dad8361302_17 i) = .yes :=
  positive_iff check_64dad8361302_17 e i
example : tests check_64dad8361302_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十三条（节选）　食品小作坊生产经营活动应当符合《中华人民共和国食品安全法》规定的与其生产经营规模、条件相适应的食品安全要求，保证所生产经营的食品卫生、无毒、无害，并符合下列要求：（一）食品原料、食品添加剂及食品相关产品来源明确、符合有关食品安全标准；（二）用水符合国家规定的生活饮用水卫生标准；
按共同前提逐项核对前两项归属
-/
def check_3a2b557dc59b_13 : Rule :=
  ⟨"食品小作坊生产经营活动应当符合《中华人民共和国食品安全法》规定的与其生产经营规模、条件相适应的食品安全要求，保证所生产经营的食品卫生、无毒、无害，并符合下列要求", .member, "食品原料、食品添加剂及食品相关产品来源明确、符合有关食品安全标准", "用水符合国家规定的生活饮用水卫生标准"⟩
theorem rule_3a2b557dc59b_13 (e : Evidence) (i : Position) :
    review check_3a2b557dc59b_13 e i = .listed ↔
    e.applies check_3a2b557dc59b_13 i (words check_3a2b557dc59b_13 i) = .yes ∧
    e.fact check_3a2b557dc59b_13 i (words check_3a2b557dc59b_13 i) = .yes :=
  positive_iff check_3a2b557dc59b_13 e i
example : tests check_3a2b557dc59b_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
