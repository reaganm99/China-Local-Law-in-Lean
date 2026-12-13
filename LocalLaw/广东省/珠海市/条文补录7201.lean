import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第十九条（节选）　市人民代表大会常务委员会会同中山市人民代表大会常务委员会建立监督协同机制，
制度建设动作核对
-/
def check_c3a431782db0_19 : Rule :=
  ⟨"市人民代表大会常务委员会会同中山市人民代表大会常务委员会", .stated, "", .establish, none, "监督协同机制"⟩
theorem rule_c3a431782db0_19 (e : Evidence) :
    review check_c3a431782db0_19 e = .matched ↔ confirmed check_c3a431782db0_19 e :=
  matched_iff check_c3a431782db0_19 e
example : tests check_c3a431782db0_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第九条（节选）　开办市场实行企业登记注册制度。
制度运行与推行核对
-/
def check_301cf70e3713_9 : Rule :=
  ⟨"开办市场", .stated, "", .operate, none, "企业登记注册制度"⟩
theorem rule_301cf70e3713_9 (e : Evidence) :
    review check_301cf70e3713_9 e = .matched ↔ confirmed check_301cf70e3713_9 e :=
  matched_iff check_301cf70e3713_9 e
example : tests check_301cf70e3713_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第十六条（节选）　本市与中山市、江门市共同建立健全固体废物污染防治领域司法工作协作机制，
制度建立和完善分项核对
-/
def check_03ce6f31901d_16 : Rule :=
  ⟨"本市与中山市、江门市", .stated, "共同", .establish, (some .strengthen), "固体废物污染防治领域司法工作协作机制"⟩
theorem rule_03ce6f31901d_16 (e : Evidence) :
    review check_03ce6f31901d_16 e = .matched ↔ confirmed check_03ce6f31901d_16 e :=
  matched_iff check_03ce6f31901d_16 e
example : tests check_03ce6f31901d_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第四十条（节选）　地下管线工程实行工程档案预验收制度，
制度运行与推行核对
-/
def check_e5f1db6603dc_40 : Rule :=
  ⟨"地下管线工程", .stated, "", .operate, none, "工程档案预验收制度"⟩
theorem rule_e5f1db6603dc_40 (e : Evidence) :
    review check_e5f1db6603dc_40 e = .matched ↔ confirmed check_e5f1db6603dc_40 e :=
  matched_iff check_e5f1db6603dc_40 e
example : tests check_e5f1db6603dc_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十六条（节选）　本市建立和完善新时代文明实践组织体系，
制度建立和完善分项核对
-/
def check_a7368e6db50d_26 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "新时代文明实践组织体系"⟩
theorem rule_a7368e6db50d_26 (e : Evidence) :
    review check_a7368e6db50d_26 e = .matched ↔ confirmed check_a7368e6db50d_26 e :=
  matched_iff check_a7368e6db50d_26 e
example : tests check_a7368e6db50d_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三条（节选）　珠海海事管理机构（以下简称海事机构）依法对所辖水域实施水上交通安全监督管理，
制度运行与推行核对
-/
def check_3c4dcfe661fa_3 : Rule :=
  ⟨"珠海海事管理机构（以下简称海事机构）依法对所辖水域", .stated, "", .implement, none, "水上交通安全监督管理"⟩
theorem rule_3c4dcfe661fa_3 (e : Evidence) :
    review check_3c4dcfe661fa_3 e = .matched ↔ confirmed check_3c4dcfe661fa_3 e :=
  matched_iff check_3c4dcfe661fa_3 e
example : tests check_3c4dcfe661fa_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
