import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第十二条（节选）　管廊建设工程的勘察、设计、施工、监理等应当依照有关法律、法规和规章规定进行，
遵照依据核对
-/
def check_f63c41f8068a_12 : Rule := ⟨"管廊建设工程的勘察、设计、施工、监理等", .source, "依照", "有关法律、法规和规章规定", "进行"⟩
theorem rule_f63c41f8068a_12 (e : Evidence) :
    review check_f63c41f8068a_12 e = .met ↔ fulfilled check_f63c41f8068a_12 e :=
  met_iff check_f63c41f8068a_12 e
example : tests check_f63c41f8068a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十七条（节选）　城市管理综合执法文书的送达应当依照相关法律规定执行。
遵照依据核对
-/
def check_8915c30b0427_27 : Rule := ⟨"城市管理综合执法文书的送达", .source, "依照", "相关法律规定", "执行"⟩
theorem rule_8915c30b0427_27 (e : Evidence) :
    review check_8915c30b0427_27 e = .met ↔ fulfilled check_8915c30b0427_27 e :=
  met_iff check_8915c30b0427_27 e
example : tests check_8915c30b0427_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十五条（节选）　新建、扩建、改建工程项目和开发住宅区项目需要绿化的，配套绿地工程应当按照标准建设，
遵照依据核对
-/
def check_096385870b5a_15 : Rule := ⟨"新建、扩建、改建工程项目和开发住宅区项目需要绿化的，配套绿地工程", .source, "按照", "标准", "建设"⟩
theorem rule_096385870b5a_15 (e : Evidence) :
    review check_096385870b5a_15 e = .met ↔ fulfilled check_096385870b5a_15 e :=
  met_iff check_096385870b5a_15 e
example : tests check_096385870b5a_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第六条（节选）　市、县（区）人民政府，乡镇人民政府、街道办事处应当采取多种形式开展平台服务进村镇、进社区、进楼宇、进家庭活动，
明示途径核对
-/
def check_6a8630801f77_6 : Rule := ⟨"市、县（区）人民政府，乡镇人民政府、街道办事处", .means, "采取", "多种形式", "开展平台服务进村镇、进社区、进楼宇、进家庭活动"⟩
theorem rule_6a8630801f77_6 (e : Evidence) :
    review check_6a8630801f77_6 e = .met ↔ fulfilled check_6a8630801f77_6 e :=
  met_iff check_6a8630801f77_6 e
example : tests check_6a8630801f77_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第十条（节选）　市人民政府、祖厉河流域县级人民政府应当采取以下措施，加大全流域水源涵养区、重要水源补给地、各类水体湿地生态环境保护修复力度，
明示途径核对
-/
def check_0dfddc58cb18_10 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府", .means, "采取", "以下措施", "加大全流域水源涵养区、重要水源补给地、各类水体湿地生态环境保护修复力度"⟩
theorem rule_0dfddc58cb18_10 (e : Evidence) :
    review check_0dfddc58cb18_10 e = .met ↔ fulfilled check_0dfddc58cb18_10 e :=
  met_iff check_0dfddc58cb18_10 e
example : tests check_0dfddc58cb18_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十三条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_0dfddc58cb18_33 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_0dfddc58cb18_33 (e : Evidence) :
    review check_0dfddc58cb18_33 e = .met ↔ fulfilled check_0dfddc58cb18_33 e :=
  met_iff check_0dfddc58cb18_33 e
example : tests check_0dfddc58cb18_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当通过新建、改造、提升等方式，建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等，
明示途径核对
-/
def check_4f6fbe856662_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", .means, "通过", "新建、改造、提升等方式", "建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等"⟩
theorem rule_4f6fbe856662_29 (e : Evidence) :
    review check_4f6fbe856662_29 e = .met ↔ fulfilled check_4f6fbe856662_29 e :=
  met_iff check_4f6fbe856662_29 e
example : tests check_4f6fbe856662_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
