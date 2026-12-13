import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第一条（节选）　为了规范立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0230585ca992_1 : Rule :=
  ⟨"规范立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》等法律法规"), (some "结合本市实际")⟩
theorem rule_0230585ca992_1 (e : Evidence) :
    review check_0230585ca992_1 e = .allSupported ↔ aligned check_0230585ca992_1 e :=
  allSupported_iff check_0230585ca992_1 e
example : tests check_0230585ca992_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第一条（节选）　为了加强停车管理，规范停车秩序，提升停车服务水平，促进全市交通协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7678dc79ca7b_1 : Rule :=
  ⟨"加强停车管理", "规范停车秩序", ["提升停车服务水平", "促进全市交通协调发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7678dc79ca7b_1 (e : Evidence) :
    review check_7678dc79ca7b_1 e = .allSupported ↔ aligned check_7678dc79ca7b_1 e :=
  allSupported_iff check_7678dc79ca7b_1 e
example : tests check_7678dc79ca7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第一条（节选）　为了加强城市公园的规划、建设、保护和管理，促进城市公园事业健康有序发展，改善城市生态和人居环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_216f9cbd1eb5_1 : Rule :=
  ⟨"加强城市公园的规划、建设、保护和管理", "促进城市公园事业健康有序发展", ["改善城市生态和人居环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_216f9cbd1eb5_1 (e : Evidence) :
    review check_216f9cbd1eb5_1 e = .allSupported ↔ aligned check_216f9cbd1eb5_1 e :=
  allSupported_iff check_216f9cbd1eb5_1 e
example : tests check_216f9cbd1eb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第一条（节选）　为了规范城市餐厨垃圾管理，促进餐厨垃圾无害化处理和资源化利用，根据《中华人民共和国食品安全法》《中华人民共和国固体废物污染环境防治法》《国务院城市市容和环境卫生管理条例》《宁夏回族自治区市容环境卫生管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_abb49b143a3f_1 : Rule :=
  ⟨"规范城市餐厨垃圾管理", "促进餐厨垃圾无害化处理和资源化利用", [], (some "根据《中华人民共和国食品安全法》《中华人民共和国固体废物污染环境防治法》《国务院城市市容和环境卫生管理条例》《宁夏回族自治区市容环境卫生管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_abb49b143a3f_1 (e : Evidence) :
    review check_abb49b143a3f_1 e = .allSupported ↔ aligned check_abb49b143a3f_1 e :=
  allSupported_iff check_abb49b143a3f_1 e
example : tests check_abb49b143a3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第一条（节选）　为了防治工业企业大气污染，推进生态文明建设，促进经济社会可持续发展，保障公众健康，根据有关法律法规等规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf4631e12b72_1 : Rule :=
  ⟨"防治工业企业大气污染", "推进生态文明建设", ["促进经济社会可持续发展", "保障公众健康"], (some "根据有关法律法规等规定"), (some "结合本市实际")⟩
theorem rule_cf4631e12b72_1 (e : Evidence) :
    review check_cf4631e12b72_1 e = .allSupported ↔ aligned check_cf4631e12b72_1 e :=
  allSupported_iff check_cf4631e12b72_1 e
example : tests check_cf4631e12b72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第一条（节选）　为了防治工业固体废物污染环境，合理利用资源，保障公众健康，维护生态安全，促进经济社会可持续发展，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a84f254ab96_1 : Rule :=
  ⟨"防治工业固体废物污染环境", "合理利用资源", ["保障公众健康", "维护生态安全", "促进经济社会可持续发展"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_5a84f254ab96_1 (e : Evidence) :
    review check_5a84f254ab96_1 e = .allSupported ↔ aligned check_5a84f254ab96_1 e :=
  allSupported_iff check_5a84f254ab96_1 e
example : tests check_5a84f254ab96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第一条（节选）　为了加强工业遗产的保护与利用，传承和展示工业文明，弘扬工业文化，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d52a1278cf9_1 : Rule :=
  ⟨"加强工业遗产的保护与利用", "传承和展示工业文明", ["弘扬工业文化"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_5d52a1278cf9_1 (e : Evidence) :
    review check_5d52a1278cf9_1 e = .allSupported ↔ aligned check_5d52a1278cf9_1 e :=
  allSupported_iff check_5d52a1278cf9_1 e
example : tests check_5d52a1278cf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第一条（节选）　为了加强市容和环境卫生管理，维护整洁、优美、文明的市容环境，保障居民身体健康，根据国务院《城市市容和环境卫生管理条例》《宁夏回族自治区市容环境卫生管理条例》和相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_049b5ff1637b_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "维护整洁、优美、文明的市容环境", ["保障居民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》《宁夏回族自治区市容环境卫生管理条例》和相关法律、法规"), (some "结合本市实际")⟩
theorem rule_049b5ff1637b_1 (e : Evidence) :
    review check_049b5ff1637b_1 e = .allSupported ↔ aligned check_049b5ff1637b_1 e :=
  allSupported_iff check_049b5ff1637b_1 e
example : tests check_049b5ff1637b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第一条（节选）　为规范物业管理活动，维护物业管理相关主体的合法权益，建设文明和谐美丽小区，营造良好的居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e18d872fbe8c_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["建设文明和谐美丽小区", "营造良好的居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e18d872fbe8c_1 (e : Evidence) :
    review check_e18d872fbe8c_1 e = .allSupported ↔ aligned check_e18d872fbe8c_1 e :=
  allSupported_iff check_e18d872fbe8c_1 e
example : tests check_e18d872fbe8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee218804171f_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_ee218804171f_1 (e : Evidence) :
    review check_ee218804171f_1 e = .allSupported ↔ aligned check_ee218804171f_1 e :=
  allSupported_iff check_ee218804171f_1 e
example : tests check_ee218804171f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
