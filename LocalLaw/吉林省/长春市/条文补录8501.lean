import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二条（节选）　本条例适用于净月潭风景区的规划、保护、利用和管理。
直接适用与事项核对
-/
def check_af72032b615f_2 : Rule :=
  ⟨none, "净月潭风景区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_af72032b615f_2 (e : Evidence) :
    review check_af72032b615f_2 e = expected check_af72032b615f_2 ↔ applies check_af72032b615f_2 e :=
  conclusion_iff check_af72032b615f_2 e
example : tests check_af72032b615f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第四条（节选）　市人大常委会在市人民代表大会闭会期间对本市国家机关工作人员的任免、决定任免、批准任免、批准罢免、决定代理、决定接受辞职、撤销职务等事项，适用本办法。
直接适用与事项核对
-/
def check_ca8334b4bb06_4 : Rule :=
  ⟨none, "市人大常委会在市人民代表大会闭会期间对本市国家机关工作人员的任免、决定任免、批准任免、批准罢免、决定代理、决定接受辞职、撤销职务等事项", .direct, "本办法", false⟩
theorem rule_ca8334b4bb06_4 (e : Evidence) :
    review check_ca8334b4bb06_4 e = expected check_ca8334b4bb06_4 ↔ applies check_ca8334b4bb06_4 e :=
  conclusion_iff check_ca8334b4bb06_4 e
example : tests check_ca8334b4bb06_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第二条（节选）　本条例适用于本市城市规划区内公园的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_5dd8178d2b35_2 : Rule :=
  ⟨some "本市城市规划区内", "公园的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_5dd8178d2b35_2 (e : Evidence) :
    review check_5dd8178d2b35_2 e = expected check_5dd8178d2b35_2 ↔ applies check_5dd8178d2b35_2 e :=
  conclusion_iff check_5dd8178d2b35_2 e
example : tests check_5dd8178d2b35_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第四十四条（节选）　各县（市）公园的规划、建设、保护和管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_5dd8178d2b35_44 : Rule :=
  ⟨none, "各县（市）公园的规划、建设、保护和管理", .optional, "本条例执行", false⟩
theorem rule_5dd8178d2b35_44 (e : Evidence) :
    review check_5dd8178d2b35_44 e = expected check_5dd8178d2b35_44 ↔ applies check_5dd8178d2b35_44 e :=
  conclusion_iff check_5dd8178d2b35_44 e
example : tests check_5dd8178d2b35_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二条（节选）　为了公共利益的需要，在本市行政区域内，对国有土地上房屋实施征收与补偿，适用本条例。
直接适用与事项核对
-/
def check_71d2fef7b361_2 : Rule :=
  ⟨none, "为了公共利益的需要，在本市行政区域内，对国有土地上房屋实施征收与补偿", .direct, "本条例", false⟩
theorem rule_71d2fef7b361_2 (e : Evidence) :
    review check_71d2fef7b361_2 e = expected check_71d2fef7b361_2 ↔ applies check_71d2fef7b361_2 e :=
  conclusion_iff check_71d2fef7b361_2 e
example : tests check_71d2fef7b361_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第六十四条（节选）　公主岭市、榆树市、德惠市、农安县城市供热管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_50454684dd2d_64 : Rule :=
  ⟨none, "公主岭市、榆树市、德惠市、农安县城市供热管理", .optional, "本条例执行", false⟩
theorem rule_50454684dd2d_64 (e : Evidence) :
    review check_50454684dd2d_64 e = expected check_50454684dd2d_64 ↔ applies check_50454684dd2d_64 e :=
  conclusion_iff check_50454684dd2d_64 e
example : tests check_50454684dd2d_64 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二条（节选）　网络预约出租汽车的管理不适用本条例。
排除适用与事项核对
-/
def check_8fad988accee_2 : Rule :=
  ⟨none, "网络预约出租汽车的管理", .exclude, "本条例", false⟩
theorem rule_8fad988accee_2 (e : Evidence) :
    review check_8fad988accee_2 e = expected check_8fad988accee_2 ↔ applies check_8fad988accee_2 e :=
  conclusion_iff check_8fad988accee_2 e
example : tests check_8fad988accee_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二条（节选）　在本市市区内国有土地上进行房地产开发经营及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_f1305c0c50b3_2 : Rule :=
  ⟨some "在本市市区内", "国有土地上进行房地产开发经营及其监督管理", .direct, "本条例", false⟩
theorem rule_f1305c0c50b3_2 (e : Evidence) :
    review check_f1305c0c50b3_2 e = expected check_f1305c0c50b3_2 ↔ applies check_f1305c0c50b3_2 e :=
  conclusion_iff check_f1305c0c50b3_2 e
example : tests check_f1305c0c50b3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第三十四条（节选）　在市区外国有土地上进行房地产开发经营，实施房地产开发经营监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_f1305c0c50b3_34 : Rule :=
  ⟨none, "在市区外国有土地上进行房地产开发经营，实施房地产开发经营监督管理", .byReference, "本条例执行", false⟩
theorem rule_f1305c0c50b3_34 (e : Evidence) :
    review check_f1305c0c50b3_34 e = expected check_f1305c0c50b3_34 ↔ applies check_f1305c0c50b3_34 e :=
  conclusion_iff check_f1305c0c50b3_34 e
example : tests check_f1305c0c50b3_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第三十三条（节选）　各县（市）的城市房屋安全管理工作可参照本条例执行。
可选参照与事项核对
-/
def check_f9676546c285_33 : Rule :=
  ⟨none, "各县（市）的城市房屋安全管理工作", .optional, "本条例执行", false⟩
theorem rule_f9676546c285_33 (e : Evidence) :
    review check_f9676546c285_33 e = expected check_f9676546c285_33 ↔ applies check_f9676546c285_33 e :=
  conclusion_iff check_f9676546c285_33 e
example : tests check_f9676546c285_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第五十三条（节选）　各县（市）城市管理工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_0b4d06f02c98_53 : Rule :=
  ⟨none, "各县（市）城市管理工作", .optional, "本条例执行", false⟩
theorem rule_0b4d06f02c98_53 (e : Evidence) :
    review check_0b4d06f02c98_53 e = expected check_0b4d06f02c98_53 ↔ applies check_0b4d06f02c98_53 e :=
  conclusion_iff check_0b4d06f02c98_53 e
example : tests check_0b4d06f02c98_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_6bf7c35e6774_2 : Rule :=
  ⟨some "本市城市规划区内", "城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_6bf7c35e6774_2 (e : Evidence) :
    review check_6bf7c35e6774_2 e = expected check_6bf7c35e6774_2 ↔ applies check_6bf7c35e6774_2 e :=
  conclusion_iff check_6bf7c35e6774_2 e
example : tests check_6bf7c35e6774_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第五十一条（节选）　各县（市）城市绿化的规划、建设、保护和管理可以参照本条例执行。
可选参照与事项核对
-/
def check_6bf7c35e6774_51 : Rule :=
  ⟨none, "各县（市）城市绿化的规划、建设、保护和管理", .optional, "本条例执行", false⟩
theorem rule_6bf7c35e6774_51 (e : Evidence) :
    review check_6bf7c35e6774_51 e = expected check_6bf7c35e6774_51 ↔ applies check_6bf7c35e6774_51 e :=
  conclusion_iff check_6bf7c35e6774_51 e
example : tests check_6bf7c35e6774_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十八条（节选）　小学、特殊教育学校、福利机构、康复机构等附设的幼儿园（班）等学前教育机构适用本条例。
直接适用与事项核对
-/
def check_d9106782bc39_48 : Rule :=
  ⟨none, "小学、特殊教育学校、福利机构、康复机构等附设的幼儿园（班）等学前教育机构", .direct, "本条例", false⟩
theorem rule_d9106782bc39_48 (e : Evidence) :
    review check_d9106782bc39_48 e = expected check_d9106782bc39_48 ↔ applies check_d9106782bc39_48 e :=
  conclusion_iff check_d9106782bc39_48 e
example : tests check_d9106782bc39_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二条（节选）　本条例适用于长春市建成区、县（市）人民政府所在地以及其他实行城市化管理区域的市容和环境卫生管理。
直接适用与事项核对
-/
def check_19bd959a2791_2 : Rule :=
  ⟨none, "长春市建成区、县（市）人民政府所在地以及其他实行城市化管理区域的市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_19bd959a2791_2 (e : Evidence) :
    review check_19bd959a2791_2 e = expected check_19bd959a2791_2 ↔ applies check_19bd959a2791_2 e :=
  conclusion_iff check_19bd959a2791_2 e
example : tests check_19bd959a2791_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第八十二条（节选）　具有独立价值的特定空间以及码头、油库等其他建筑物、构筑物的登记，可以参照本条例执行。
可选参照与事项核对
-/
def check_d00e61dcbfa1_82 : Rule :=
  ⟨none, "具有独立价值的特定空间以及码头、油库等其他建筑物、构筑物的登记", .optional, "本条例执行", false⟩
theorem rule_d00e61dcbfa1_82 (e : Evidence) :
    review check_d00e61dcbfa1_82 e = expected check_d00e61dcbfa1_82 ↔ applies check_d00e61dcbfa1_82 e :=
  conclusion_iff check_d00e61dcbfa1_82 e
example : tests check_d00e61dcbfa1_82 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第二条（节选）　本市市区范围内机动车停车场规划、建设、使用和管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_a13915b9f595_2 : Rule :=
  ⟨some "本市市区范围内", "机动车停车场规划、建设、使用和管理及其相关活动", .direct, "本条例", false⟩
theorem rule_a13915b9f595_2 (e : Evidence) :
    review check_a13915b9f595_2 e = expected check_a13915b9f595_2 ↔ applies check_a13915b9f595_2 e :=
  conclusion_iff check_a13915b9f595_2 e
example : tests check_a13915b9f595_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第四十五条（节选）　本市县（市）停车场管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_a13915b9f595_45 : Rule :=
  ⟨none, "本市县（市）停车场管理", .optional, "本条例执行", false⟩
theorem rule_a13915b9f595_45 (e : Evidence) :
    review check_a13915b9f595_45 e = expected check_a13915b9f595_45 ↔ applies check_a13915b9f595_45 e :=
  conclusion_iff check_a13915b9f595_45 e
example : tests check_a13915b9f595_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二条（节选）　本条例适用于本市市区范围内燃气规划与应急保障、燃气经营与服务、燃气设施保护、燃气使用、燃气安全及相关管理活动。
直接适用与事项核对
-/
def check_efdbfeede6b7_2 : Rule :=
  ⟨some "本市市区范围内", "燃气规划与应急保障、燃气经营与服务、燃气设施保护、燃气使用、燃气安全及相关管理活动", .direct, "本条例", false⟩
theorem rule_efdbfeede6b7_2 (e : Evidence) :
    review check_efdbfeede6b7_2 e = expected check_efdbfeede6b7_2 ↔ applies check_efdbfeede6b7_2 e :=
  conclusion_iff check_efdbfeede6b7_2 e
example : tests check_efdbfeede6b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第七十九条（节选）　公主岭市、榆树市、德惠市、农安县燃气管理可以参照本条例执行。
可选参照与事项核对
-/
def check_efdbfeede6b7_79 : Rule :=
  ⟨none, "公主岭市、榆树市、德惠市、农安县燃气管理", .optional, "本条例执行", false⟩
theorem rule_efdbfeede6b7_79 (e : Evidence) :
    review check_efdbfeede6b7_79 e = expected check_efdbfeede6b7_79 ↔ applies check_efdbfeede6b7_79 e :=
  conclusion_iff check_efdbfeede6b7_79 e
example : tests check_efdbfeede6b7_79 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二条（节选）　非公共场所且仅供单一家庭安装使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_e17ad2032e30_2 : Rule :=
  ⟨none, "非公共场所且仅供单一家庭安装使用的电梯", .exclude, "本条例", false⟩
theorem rule_e17ad2032e30_2 (e : Evidence) :
    review check_e17ad2032e30_2 e = expected check_e17ad2032e30_2 ↔ applies check_e17ad2032e30_2 e :=
  conclusion_iff check_e17ad2032e30_2 e
example : tests check_e17ad2032e30_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第二条（节选）　本条例适用于长春市社会科学优秀成果奖的申报、评审、授予工作。
直接适用与事项核对
-/
def check_bc76fff56a18_2 : Rule :=
  ⟨none, "长春市社会科学优秀成果奖的申报、评审、授予工作", .direct, "本条例", false⟩
theorem rule_bc76fff56a18_2 (e : Evidence) :
    review check_bc76fff56a18_2 e = expected check_bc76fff56a18_2 ↔ applies check_bc76fff56a18_2 e :=
  conclusion_iff check_bc76fff56a18_2 e
example : tests check_bc76fff56a18_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二条（节选）　本条例适用于汽开区的建设和管理。
直接适用与事项核对
-/
def check_9a4f77c01dfc_2 : Rule :=
  ⟨none, "汽开区的建设和管理", .direct, "本条例", false⟩
theorem rule_9a4f77c01dfc_2 (e : Evidence) :
    review check_9a4f77c01dfc_2 e = expected check_9a4f77c01dfc_2 ↔ applies check_9a4f77c01dfc_2 e :=
  conclusion_iff check_9a4f77c01dfc_2 e
example : tests check_9a4f77c01dfc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二条（节选）　本条例适用于高新区内的组织和个人。
直接适用与事项核对
-/
def check_4604e8b75234_2 : Rule :=
  ⟨none, "高新区内的组织和个人", .direct, "本条例", false⟩
theorem rule_4604e8b75234_2 (e : Evidence) :
    review check_4604e8b75234_2 e = expected check_4604e8b75234_2 ↔ applies check_4604e8b75234_2 e :=
  conclusion_iff check_4604e8b75234_2 e
example : tests check_4604e8b75234_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
