import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第一条（节选）　为了弘扬传统漆艺文化，加强国家级非物质文化遗产平遥推光漆器髹饰技艺的保护、保存工作，根据《中华人民共和国非物质文化遗产法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bee3c3390662_1 : Rule :=
  ⟨"弘扬传统漆艺文化", "加强国家级非物质文化遗产平遥推光漆器髹饰技艺的保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》等法律法规"), (some "结合本市实际")⟩
theorem rule_bee3c3390662_1 (e : Evidence) :
    review check_bee3c3390662_1 e = .allSupported ↔ aligned check_bee3c3390662_1 e :=
  allSupported_iff check_bee3c3390662_1 e
example : tests check_bee3c3390662_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高立法质量，根据《中华人民共和国立法法》《山西省地方立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3155e3327e6_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高立法质量"], (some "根据《中华人民共和国立法法》《山西省地方立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_f3155e3327e6_1 (e : Evidence) :
    review check_f3155e3327e6_1 e = .allSupported ↔ aligned check_f3155e3327e6_1 e :=
  allSupported_iff check_f3155e3327e6_1 e
example : tests check_f3155e3327e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第一条（节选）　为了加强平遥牛肉品牌保护，传承平遥牛肉传统加工技艺，促进平遥牛肉产业高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_57375bba726f_1 : Rule :=
  ⟨"加强平遥牛肉品牌保护", "传承平遥牛肉传统加工技艺", ["促进平遥牛肉产业高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_57375bba726f_1 (e : Evidence) :
    review check_57375bba726f_1 e = .allSupported ↔ aligned check_57375bba726f_1 e :=
  allSupported_iff check_57375bba726f_1 e
example : tests check_57375bba726f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第一条（节选）　为了加强扬尘污染防治，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ae9c336785c_1 : Rule :=
  ⟨"加强扬尘污染防治", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8ae9c336785c_1 (e : Evidence) :
    review check_8ae9c336785c_1 e = .allSupported ↔ aligned check_8ae9c336785c_1 e :=
  allSupported_iff check_8ae9c336785c_1 e
example : tests check_8ae9c336785c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理，保护和改善城市生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f015a54d8ddb_1 : Rule :=
  ⟨"加快推进海绵城市建设", "规范海绵城市建设管理", ["保护和改善城市生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f015a54d8ddb_1 (e : Evidence) :
    review check_f015a54d8ddb_1 e = .allSupported ↔ aligned check_f015a54d8ddb_1 e :=
  allSupported_iff check_f015a54d8ddb_1 e
example : tests check_f015a54d8ddb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第一条（节选）　为了防治燃煤污染，改善大气环境质量，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd849316cd96_1 : Rule :=
  ⟨"防治燃煤污染", "改善大气环境质量", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_dd849316cd96_1 (e : Evidence) :
    review check_dd849316cd96_1 e = .allSupported ↔ aligned check_dd849316cd96_1 e :=
  allSupported_iff check_dd849316cd96_1 e
example : tests check_dd849316cd96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《山西省城乡垃圾管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9dc24a9dc065_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《山西省城乡垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9dc24a9dc065_1 (e : Evidence) :
    review check_9dc24a9dc065_1 e = .allSupported ↔ aligned check_9dc24a9dc065_1 e :=
  allSupported_iff check_9dc24a9dc065_1 e
example : tests check_9dc24a9dc065_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第一条（节选）　为了加强电动自行车管理，预防和减少道路交通事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bd5ade0056f_1 : Rule :=
  ⟨"加强电动自行车管理", "预防和减少道路交通事故", ["保护公民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_3bd5ade0056f_1 (e : Evidence) :
    review check_3bd5ade0056f_1 e = .allSupported ↔ aligned check_3bd5ade0056f_1 e :=
  allSupported_iff check_3bd5ade0056f_1 e
example : tests check_3bd5ade0056f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第一条（节选）　为了加强电梯安全工作，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d97717d95e4_1 : Rule :=
  ⟨"加强电梯安全工作", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8d97717d95e4_1 (e : Evidence) :
    review check_8d97717d95e4_1 e = .allSupported ↔ aligned check_8d97717d95e4_1 e :=
  allSupported_iff check_8d97717d95e4_1 e
example : tests check_8d97717d95e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护，保障饮用水安全，维护公众身体健康和生命安全，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《山西省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0f77e9bab36_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护", "保障饮用水安全", ["维护公众身体健康和生命安全"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《山西省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a0f77e9bab36_1 (e : Evidence) :
    review check_a0f77e9bab36_1 e = .allSupported ↔ aligned check_a0f77e9bab36_1 e :=
  allSupported_iff check_a0f77e9bab36_1 e
example : tests check_a0f77e9bab36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第一条（节选）　为了加强餐厨废弃物管理，促进资源循环利用，维护环境卫生，保障食品安全和公众身体健康，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec05bfbecb8b_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "促进资源循环利用", ["维护环境卫生", "保障食品安全和公众身体健康"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_ec05bfbecb8b_1 (e : Evidence) :
    review check_ec05bfbecb8b_1 e = .allSupported ↔ aligned check_ec05bfbecb8b_1 e :=
  allSupported_iff check_ec05bfbecb8b_1 e
example : tests check_ec05bfbecb8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文节选
第一条（节选）　为了保证餐饮服务卫生和食品安全，保障公众身体健康，根据《中华人民共和国食品安全法》、《山西省食品小作坊小经营店小摊点管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_855b6cf2819d_1 : Rule :=
  ⟨"保证餐饮服务卫生和食品安全", "保障公众身体健康", [], (some "根据《中华人民共和国食品安全法》、《山西省食品小作坊小经营店小摊点管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_855b6cf2819d_1 (e : Evidence) :
    review check_855b6cf2819d_1 e = .allSupported ↔ aligned check_855b6cf2819d_1 e :=
  allSupported_iff check_855b6cf2819d_1 e
example : tests check_855b6cf2819d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
