import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十八条（节选）　有关部门、单位及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）对人身、财产安全需要保护的见义勇为行为人及其亲属不依法采取保护措施的；（二）对因实施见义勇为行为负伤的人员拒绝、推诿或者拖延救治的；
按共同前提逐项核对前两项归属
-/
def check_98777e5c8912_38 : Rule :=
  ⟨"有关部门、单位及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "对人身、财产安全需要保护的见义勇为行为人及其亲属不依法采取保护措施的", "对因实施见义勇为行为负伤的人员拒绝、推诿或者拖延救治的"⟩
theorem rule_98777e5c8912_38 (e : Evidence) (i : Position) :
    review check_98777e5c8912_38 e i = .listed ↔
    e.applies check_98777e5c8912_38 i (words check_98777e5c8912_38 i) = .yes ∧
    e.fact check_98777e5c8912_38 i (words check_98777e5c8912_38 i) = .yes :=
  positive_iff check_98777e5c8912_38 e i
example : tests check_98777e5c8912_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第七十八条（节选）　接到生产安全事故报告后，有关人民政府、负有安全生产监督管理职责的部门应当依法履行以下职责：（一）按照国家有关规定立即上报事故情况，不得隐瞒不报、谎报或者迟报；（二）生产安全事故发生地人民政府和负有安全生产监督管理职责的部门负责人应当按照生产安全事故应急救援预案要求立即赶赴事故现场，组织抢救；
按共同前提逐项核对前两项归属
-/
def check_16c5d607e5bb_78 : Rule :=
  ⟨"接到生产安全事故报告后，有关人民政府、负有安全生产监督管理职责的部门应当依法履行以下职责", .member, "按照国家有关规定立即上报事故情况，不得隐瞒不报、谎报或者迟报", "生产安全事故发生地人民政府和负有安全生产监督管理职责的部门负责人应当按照生产安全事故应急救援预案要求立即赶赴事故现场，组织抢救"⟩
theorem rule_16c5d607e5bb_78 (e : Evidence) (i : Position) :
    review check_16c5d607e5bb_78 e i = .listed ↔
    e.applies check_16c5d607e5bb_78 i (words check_16c5d607e5bb_78 i) = .yes ∧
    e.fact check_16c5d607e5bb_78 i (words check_16c5d607e5bb_78 i) = .yes :=
  positive_iff check_16c5d607e5bb_78 e i
example : tests check_16c5d607e5bb_78 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十二条（节选）　人民政府有关部门应当按照各自职责，互相配合，制止下列行为：（一）在学校、幼儿园、托儿所门口摆摊设点经商；（二）发出超标准噪音或者排放有毒、有害的废水、废气、废渣，影响学校、幼儿园、托儿所的环境卫生；
按共同前提逐项核对前两项归属
-/
def check_49adac10ca29_12 : Rule :=
  ⟨"人民政府有关部门应当按照各自职责，互相配合，制止下列行为", .member, "在学校、幼儿园、托儿所门口摆摊设点经商", "发出超标准噪音或者排放有毒、有害的废水、废气、废渣，影响学校、幼儿园、托儿所的环境卫生"⟩
theorem rule_49adac10ca29_12 (e : Evidence) (i : Position) :
    review check_49adac10ca29_12 e i = .listed ↔
    e.applies check_49adac10ca29_12 i (words check_49adac10ca29_12 i) = .yes ∧
    e.fact check_49adac10ca29_12 i (words check_49adac10ca29_12 i) = .yes :=
  positive_iff check_49adac10ca29_12 e i
example : tests check_49adac10ca29_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第六十条（节选）　业主专有部分的燃气设施是指：（一）当燃气计量装置设在户内时，指燃气计量装置后的燃气设施，不含燃气计量装置；（二）当燃气计量装置设在户外时，指燃气管道入户墙内侧的燃气设施，不含墙体内的燃气设施。
按共同前提逐项核对前两项归属
-/
def check_b321c6bf1871_60 : Rule :=
  ⟨"业主专有部分的燃气设施是指", .member, "当燃气计量装置设在户内时，指燃气计量装置后的燃气设施，不含燃气计量装置", "当燃气计量装置设在户外时，指燃气管道入户墙内侧的燃气设施，不含墙体内的燃气设施"⟩
theorem rule_b321c6bf1871_60 (e : Evidence) (i : Position) :
    review check_b321c6bf1871_60 e i = .listed ↔
    e.applies check_b321c6bf1871_60 i (words check_b321c6bf1871_60 i) = .yes ∧
    e.fact check_b321c6bf1871_60 i (words check_b321c6bf1871_60 i) = .yes :=
  positive_iff check_b321c6bf1871_60 e i
example : tests check_b321c6bf1871_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第五十四条（节选）　各级人民政府及其有关部门违反本条例规定，有下列行为之一的，按照管理权限，由同级禁毒委员会或者上级机关、主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未在期限内完成重点整治地区的整治工作目标的；（二）泄露举报人或者戒毒人员身份信息的；
按共同前提逐项核对前两项归属
-/
def check_4797477adf6c_54 : Rule :=
  ⟨"各级人民政府及其有关部门违反本条例规定，有下列行为之一的，按照管理权限，由同级禁毒委员会或者上级机关、主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未在期限内完成重点整治地区的整治工作目标的", "泄露举报人或者戒毒人员身份信息的"⟩
theorem rule_4797477adf6c_54 (e : Evidence) (i : Position) :
    review check_4797477adf6c_54 e i = .listed ↔
    e.applies check_4797477adf6c_54 i (words check_4797477adf6c_54 i) = .yes ∧
    e.fact check_4797477adf6c_54 i (words check_4797477adf6c_54 i) = .yes :=
  positive_iff check_4797477adf6c_54 e i
example : tests check_4797477adf6c_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第十三条（节选）　禁止小作坊、小餐饮、小摊点下列生产经营行为：（一）使用非食品原料生产制作食品，或者在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者使用回收食品作为原料生产加工食品；（二）经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类及其制品；
按共同前提逐项核对前两项归属
-/
def check_aa22771d1c87_13 : Rule :=
  ⟨"禁止小作坊、小餐饮、小摊点下列生产经营行为", .member, "使用非食品原料生产制作食品，或者在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者使用回收食品作为原料生产加工食品", "经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类及其制品"⟩
theorem rule_aa22771d1c87_13 (e : Evidence) (i : Position) :
    review check_aa22771d1c87_13 e i = .listed ↔
    e.applies check_aa22771d1c87_13 i (words check_aa22771d1c87_13 i) = .yes ∧
    e.fact check_aa22771d1c87_13 i (words check_aa22771d1c87_13 i) = .yes :=
  positive_iff check_aa22771d1c87_13 e i
example : tests check_aa22771d1c87_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第二十四条（节选）　白洋淀流域内禁止下列污染水体的行为：（一）向水体排放油类、酸液、碱液或者剧毒废液；（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器;
按共同前提逐项核对前两项归属
-/
def check_907bf1a50a3d_24 : Rule :=
  ⟨"白洋淀流域内禁止下列污染水体的行为", .member, "向水体排放油类、酸液、碱液或者剧毒废液", "在水体清洗装贮过油类或者有毒污染物的车辆和容器"⟩
theorem rule_907bf1a50a3d_24 (e : Evidence) (i : Position) :
    review check_907bf1a50a3d_24 e i = .listed ↔
    e.applies check_907bf1a50a3d_24 i (words check_907bf1a50a3d_24 i) = .yes ∧
    e.fact check_907bf1a50a3d_24 i (words check_907bf1a50a3d_24 i) = .yes :=
  positive_iff check_907bf1a50a3d_24 e i
example : tests check_907bf1a50a3d_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
