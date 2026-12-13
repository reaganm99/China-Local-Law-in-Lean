import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二条（节选）　在东西山绿化范围内从事绿化建设、经营管理和保护活动，适用本条例。
直接适用与事项核对
-/
def check_12753e8c963d_2 : Rule :=
  ⟨none, "在东西山绿化范围内从事绿化建设、经营管理和保护活动", .direct, "本条例", false⟩
theorem rule_12753e8c963d_2 (e : Evidence) :
    review check_12753e8c963d_2 e = expected check_12753e8c963d_2 ↔ applies check_12753e8c963d_2 e :=
  conclusion_iff check_12753e8c963d_2 e
example : tests check_12753e8c963d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二条（节选）　凡在本市行政区域内开展体育工作、体育活动、体育经营，适用本条例。
直接适用与事项核对
-/
def check_c7284fbcbe79_2 : Rule :=
  ⟨some "凡在本市行政区域内", "开展体育工作、体育活动、体育经营", .direct, "本条例", false⟩
theorem rule_c7284fbcbe79_2 (e : Evidence) :
    review check_c7284fbcbe79_2 e = expected check_c7284fbcbe79_2 ↔ applies check_c7284fbcbe79_2 e :=
  conclusion_iff check_c7284fbcbe79_2 e
example : tests check_c7284fbcbe79_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第三条（节选）　凡在兰村泉域水资源保护区范围内从事开发、利用、保护和管理泉域水资源的活动，均适用本条例。
直接适用与事项核对
-/
def check_d37420083469_3 : Rule :=
  ⟨none, "凡在兰村泉域水资源保护区范围内从事开发、利用、保护和管理泉域水资源的活动", .direct, "本条例", false⟩
theorem rule_d37420083469_3 (e : Evidence) :
    review check_d37420083469_3 e = expected check_d37420083469_3 ↔ applies check_d37420083469_3 e :=
  conclusion_iff check_d37420083469_3 e
example : tests check_d37420083469_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第二条（节选）　本办法适用于本行政区域内城市商业网点的规划、建设、使用和管理。
直接适用与事项核对
-/
def check_8a78364c442b_2 : Rule :=
  ⟨none, "本行政区域内城市商业网点的规划、建设、使用和管理", .direct, "本办法", false⟩
theorem rule_8a78364c442b_2 (e : Evidence) :
    review check_8a78364c442b_2 e = expected check_8a78364c442b_2 ↔ applies check_8a78364c442b_2 e :=
  conclusion_iff check_8a78364c442b_2 e
example : tests check_8a78364c442b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二条（节选）　本条例适用于本市城市规划区范围内城市地下管网的规划、建设、维护和管理等活动。
直接适用与事项核对
-/
def check_95e8e9156565_2 : Rule :=
  ⟨none, "本市城市规划区范围内城市地下管网的规划、建设、维护和管理等活动", .direct, "本条例", false⟩
theorem rule_95e8e9156565_2 (e : Evidence) :
    review check_95e8e9156565_2 e = expected check_95e8e9156565_2 ↔ applies check_95e8e9156565_2 e :=
  conclusion_iff check_95e8e9156565_2 e
example : tests check_95e8e9156565_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第七十一条（节选）　古交市、清徐县、阳曲县、娄烦县地下管网的规划、建设、维护和管理活动参照本条例执行。
参照执行与事项核对
-/
def check_95e8e9156565_71 : Rule :=
  ⟨none, "古交市、清徐县、阳曲县、娄烦县地下管网的规划、建设、维护和管理活动", .byReference, "本条例执行", false⟩
theorem rule_95e8e9156565_71 (e : Evidence) :
    review check_95e8e9156565_71 e = expected check_95e8e9156565_71 ↔ applies check_95e8e9156565_71 e :=
  conclusion_iff check_95e8e9156565_71 e
example : tests check_95e8e9156565_71 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第二条（节选）　凡在本市城市规划区国有土地范围内进行房地产转让、抵押、房屋租赁和房地产中介服务活动以及实施对房地产交易活动的管理，适用本条例。
直接适用与事项核对
-/
def check_e25811167d23_2 : Rule :=
  ⟨none, "凡在本市城市规划区国有土地范围内进行房地产转让、抵押、房屋租赁和房地产中介服务活动以及实施对房地产交易活动的管理", .direct, "本条例", false⟩
theorem rule_e25811167d23_2 (e : Evidence) :
    review check_e25811167d23_2 e = expected check_e25811167d23_2 ↔ applies check_e25811167d23_2 e :=
  conclusion_iff check_e25811167d23_2 e
example : tests check_e25811167d23_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第二条（节选）　本市城市规划区范围内城市排水的规划、建设、维护、管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_67c417e9b154_2 : Rule :=
  ⟨none, "本市城市规划区范围内城市排水的规划、建设、维护、管理及其相关活动", .direct, "本条例", false⟩
theorem rule_67c417e9b154_2 (e : Evidence) :
    review check_67c417e9b154_2 e = expected check_67c417e9b154_2 ↔ applies check_67c417e9b154_2 e :=
  conclusion_iff check_67c417e9b154_2 e
example : tests check_67c417e9b154_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第五十二条（节选）　县（市）排水管理可以参照本条例执行。
可选参照与事项核对
-/
def check_67c417e9b154_52 : Rule :=
  ⟨none, "县（市）排水管理", .optional, "本条例执行", false⟩
theorem rule_67c417e9b154_52 (e : Evidence) :
    review check_67c417e9b154_52 e = expected check_67c417e9b154_52 ↔ applies check_67c417e9b154_52 e :=
  conclusion_iff check_67c417e9b154_52 e
example : tests check_67c417e9b154_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第三条（节选）　本市城市规划区内城市桥梁的移交备案、养护维修、检测评估、使用和管理等活动适用本条例。
直接适用与事项核对
-/
def check_51625aff058f_3 : Rule :=
  ⟨some "本市城市规划区内", "城市桥梁的移交备案、养护维修、检测评估、使用和管理等活动", .direct, "本条例", false⟩
theorem rule_51625aff058f_3 (e : Evidence) :
    review check_51625aff058f_3 e = expected check_51625aff058f_3 ↔ applies check_51625aff058f_3 e :=
  conclusion_iff check_51625aff058f_3 e
example : tests check_51625aff058f_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第四十三条（节选）　县（市）桥梁管理工作参照本条例执行。
参照执行与事项核对
-/
def check_51625aff058f_43 : Rule :=
  ⟨none, "县（市）桥梁管理工作", .byReference, "本条例执行", false⟩
theorem rule_51625aff058f_43 (e : Evidence) :
    review check_51625aff058f_43 e = expected check_51625aff058f_43 ↔ applies check_51625aff058f_43 e :=
  conclusion_iff check_51625aff058f_43 e
example : tests check_51625aff058f_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市绿化的规划、建设、保护和管理等活动。
直接适用与事项核对
-/
def check_c2ddfae5d921_2 : Rule :=
  ⟨some "本市城市规划区内", "城市绿化的规划、建设、保护和管理等活动", .direct, "本条例", false⟩
theorem rule_c2ddfae5d921_2 (e : Evidence) :
    review check_c2ddfae5d921_2 e = expected check_c2ddfae5d921_2 ↔ applies check_c2ddfae5d921_2 e :=
  conclusion_iff check_c2ddfae5d921_2 e
example : tests check_c2ddfae5d921_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二条（节选）　凡在本市城市规划区范围内，从事城市道路规划、建设、养护、维修和管理均适用本条例。
直接适用与事项核对
-/
def check_4875b17260ec_2 : Rule :=
  ⟨none, "凡在本市城市规划区范围内，从事城市道路规划、建设、养护、维修和管理", .direct, "本条例", false⟩
theorem rule_4875b17260ec_2 (e : Evidence) :
    review check_4875b17260ec_2 e = expected check_4875b17260ec_2 ↔ applies check_4875b17260ec_2 e :=
  conclusion_iff check_4875b17260ec_2 e
example : tests check_4875b17260ec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第三十一条（节选）　县（市）行政区范围内城市道路的规划、建设、养护、维修和管理，参照本条例执行。
参照执行与事项核对
-/
def check_4875b17260ec_31 : Rule :=
  ⟨none, "县（市）行政区范围内城市道路的规划、建设、养护、维修和管理", .byReference, "本条例执行", false⟩
theorem rule_4875b17260ec_31 (e : Evidence) :
    review check_4875b17260ec_31 e = expected check_4875b17260ec_31 ↔ applies check_4875b17260ec_31 e :=
  conclusion_iff check_4875b17260ec_31 e
example : tests check_4875b17260ec_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二条（节选）　崛山围山景区的规划、建设、保护和管理，适用本办法。
直接适用与事项核对
-/
def check_bf479d4cf2c6_2 : Rule :=
  ⟨none, "崛山围山景区的规划、建设、保护和管理", .direct, "本办法", false⟩
theorem rule_bf479d4cf2c6_2 (e : Evidence) :
    review check_bf479d4cf2c6_2 e = expected check_bf479d4cf2c6_2 ↔ applies check_bf479d4cf2c6_2 e :=
  conclusion_iff check_bf479d4cf2c6_2 e
example : tests check_bf479d4cf2c6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第三条（节选）　凡在晋祠泉域水资源保护区范围内从事开发、利用、保护和管理泉域水资源的活动，均适用本条例。
直接适用与事项核对
-/
def check_5289593fbb88_3 : Rule :=
  ⟨none, "凡在晋祠泉域水资源保护区范围内从事开发、利用、保护和管理泉域水资源的活动", .direct, "本条例", false⟩
theorem rule_5289593fbb88_3 (e : Evidence) :
    review check_5289593fbb88_3 e = expected check_5289593fbb88_3 ↔ applies check_5289593fbb88_3 e :=
  conclusion_iff check_5289593fbb88_3 e
example : tests check_5289593fbb88_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二条（节选）　晋阳湖保护区内规划建设、生态保护与修复及其监督管理等适用本条例。
直接适用与事项核对
-/
def check_d7d3b02e592c_2 : Rule :=
  ⟨none, "晋阳湖保护区内规划建设、生态保护与修复及其监督管理等", .direct, "本条例", false⟩
theorem rule_d7d3b02e592c_2 (e : Evidence) :
    review check_d7d3b02e592c_2 e = expected check_d7d3b02e592c_2 ↔ applies check_d7d3b02e592c_2 e :=
  conclusion_iff check_d7d3b02e592c_2 e
example : tests check_d7d3b02e592c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第二条（节选）　凡本市行政区域内的殡葬活动均适用本办法。
直接适用与事项核对
-/
def check_da2ff37411b1_2 : Rule :=
  ⟨none, "凡本市行政区域内的殡葬活动", .direct, "本办法", false⟩
theorem rule_da2ff37411b1_2 (e : Evidence) :
    review check_da2ff37411b1_2 e = expected check_da2ff37411b1_2 ↔ applies check_da2ff37411b1_2 e :=
  conclusion_iff check_da2ff37411b1_2 e
example : tests check_da2ff37411b1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第六十五条（节选）　各开发区管辖区域内的物业管理及其监督活动，参照本条例执行。
参照执行与事项核对
-/
def check_a9475638fdb3_65 : Rule :=
  ⟨none, "各开发区管辖区域内的物业管理及其监督活动", .byReference, "本条例执行", false⟩
theorem rule_a9475638fdb3_65 (e : Evidence) :
    review check_a9475638fdb3_65 e = expected check_a9475638fdb3_65 ↔ applies check_a9475638fdb3_65 e :=
  conclusion_iff check_a9475638fdb3_65 e
example : tests check_a9475638fdb3_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三条（节选）　本条例适用于市、县（市、区）国家机关及本行政区域内的企事业单位、社会团体以及其他组织和个人。
直接适用与事项核对
-/
def check_7aa0757f96b2_3 : Rule :=
  ⟨none, "市、县（市、区）国家机关及本行政区域内的企事业单位、社会团体以及其他组织和个人", .direct, "本条例", false⟩
theorem rule_7aa0757f96b2_3 (e : Evidence) :
    review check_7aa0757f96b2_3 e = expected check_7aa0757f96b2_3 ↔ applies check_7aa0757f96b2_3 e :=
  conclusion_iff check_7aa0757f96b2_3 e
example : tests check_7aa0757f96b2_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第二条（节选）　本行政区域内的科技资源开放共享，适用本条例。
直接适用与事项核对
-/
def check_1e83094b3ac4_2 : Rule :=
  ⟨none, "本行政区域内的科技资源开放共享", .direct, "本条例", false⟩
theorem rule_1e83094b3ac4_2 (e : Evidence) :
    review check_1e83094b3ac4_2 e = expected check_1e83094b3ac4_2 ↔ applies check_1e83094b3ac4_2 e :=
  conclusion_iff check_1e83094b3ac4_2 e
example : tests check_1e83094b3ac4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第二条（节选）　本市财政性投（融）资项目评审活动适用本条例。
直接适用与事项核对
-/
def check_e3a1147da111_2 : Rule :=
  ⟨none, "本市财政性投（融）资项目评审活动", .direct, "本条例", false⟩
theorem rule_e3a1147da111_2 (e : Evidence) :
    review check_e3a1147da111_2 e = expected check_e3a1147da111_2 ↔ applies check_e3a1147da111_2 e :=
  conclusion_iff check_e3a1147da111_2 e
example : tests check_e3a1147da111_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第十六条（节选）　县、市（区）财政投资评审工作可以参照本条例执行。
可选参照与事项核对
-/
def check_e3a1147da111_16 : Rule :=
  ⟨none, "县、市（区）财政投资评审工作", .optional, "本条例执行", false⟩
theorem rule_e3a1147da111_16 (e : Evidence) :
    review check_e3a1147da111_16 e = expected check_e3a1147da111_16 ↔ applies check_e3a1147da111_16 e :=
  conclusion_iff check_e3a1147da111_16 e
example : tests check_e3a1147da111_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
