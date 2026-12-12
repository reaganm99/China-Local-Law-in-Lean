import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第四十九条（节选）　人力资源和社会保障主管部门工作人员违反本条例规定，不履行职责的，由所在单位或者行政监察机关给予行政处分。
履职行为行政处分核对
-/
def check_e54f0ca5cc62_49 : Rule := ⟨"", "由所在单位或者行政监察机关给予行政处分", some "所在单位或者行政监察机关", none, .administrative,
    "人力资源和社会保障主管部门工作人员违反本条例规定，不履行职责的", []⟩
theorem rule_e54f0ca5cc62_49 (e : Evidence) :
    review check_e54f0ca5cc62_49 e = .matched ↔ supported check_e54f0ca5cc62_49 e :=
  matched_iff check_e54f0ca5cc62_49 e
example : tests check_e54f0ca5cc62_49 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第三十一条（节选）　体育、规划、土地等有关行政部门及其工作人员，不依法履行职责的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分。
履职行为行政处分核对
-/
def check_30e8f663053d_31 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员，依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "体育、规划、土地等有关行政部门及其工作人员，不依法履行职责的", []⟩
theorem rule_30e8f663053d_31 (e : Evidence) :
    review check_30e8f663053d_31 e = .matched ↔ supported check_30e8f663053d_31 e :=
  matched_iff check_30e8f663053d_31 e
example : tests check_30e8f663053d_31 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第三十三条（节选）　控烟监管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7fbaf7880c02_33 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "控烟监管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_7fbaf7880c02_33 (e : Evidence) :
    review check_7fbaf7880c02_33 e = .matched ↔ supported check_7fbaf7880c02_33 e :=
  matched_iff check_7fbaf7880c02_33 e
example : tests check_7fbaf7880c02_33 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第四十二条（节选）　地名管理和审批部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；
履职行为行政处分核对
-/
def check_de0b118bafec_42 : Rule := ⟨"", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "地名管理和审批部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_de0b118bafec_42 (e : Evidence) :
    review check_de0b118bafec_42 e = .matched ↔ supported check_de0b118bafec_42 e :=
  matched_iff check_de0b118bafec_42 e
example : tests check_de0b118bafec_42 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第五十六条（节选）　城市供水行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或上级机关给予行政处分。
履职行为行政处分核对
-/
def check_0d59ff57251f_56 : Rule := ⟨"", "由其所在单位或上级机关给予行政处分", some "其所在单位或上级机关", none, .administrative,
    "城市供水行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0d59ff57251f_56 (e : Evidence) :
    review check_0d59ff57251f_56 e = .matched ↔ supported check_0d59ff57251f_56 e :=
  matched_iff check_0d59ff57251f_56 e
example : tests check_0d59ff57251f_56 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十九条（节选）　国家机关及其工作人员在国际化促进工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b7fbb9fe4361_59 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在国际化促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_b7fbb9fe4361_59 (e : Evidence) :
    review check_b7fbb9fe4361_59 e = .matched ↔ supported check_b7fbb9fe4361_59 e :=
  matched_iff check_b7fbb9fe4361_59 e
example : tests check_b7fbb9fe4361_59 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三十五条（节选）　大运河遗产综合保护部门、大运河遗产保护机构和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_51c721a75d5f_35 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "大运河遗产综合保护部门、大运河遗产保护机构和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_51c721a75d5f_35 (e : Evidence) :
    review check_51c721a75d5f_35 e = .matched ↔ supported check_51c721a75d5f_35 e :=
  matched_iff check_51c721a75d5f_35 e
example : tests check_51c721a75d5f_35 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第三十条（节选）　国土资源管理部门和其他从事补偿工作单位的工作人员在公务中，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予处分。
履职行为处分核对
-/
def check_ba0a3112b7a6_30 : Rule := ⟨"", "由其所在单位或者上级主管部门给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "国土资源管理部门和其他从事补偿工作单位的工作人员在公务中，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_ba0a3112b7a6_30 (e : Evidence) :
    review check_ba0a3112b7a6_30 e = .matched ↔ supported check_ba0a3112b7a6_30 e :=
  matched_iff check_ba0a3112b7a6_30 e
example : tests check_ba0a3112b7a6_30 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第四十二条（节选）　有关部门的工作人员违反本条例规定，在户外广告设施和招牌、指示牌管理工作中玩忽职守、滥用职权、徇私舞弊的，由所在单位、上级主管机关或者监察机关依法给予处分。
履职行为处分核对
-/
def check_614877fca674_42 : Rule := ⟨"", "由所在单位、上级主管机关或者监察机关依法给予处分", some "所在单位、上级主管机关或者监察机关", none, .discipline,
    "有关部门的工作人员违反本条例规定，在户外广告设施和招牌、指示牌管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_614877fca674_42 (e : Evidence) :
    review check_614877fca674_42 e = .matched ↔ supported check_614877fca674_42 e :=
  matched_iff check_614877fca674_42 e
example : tests check_614877fca674_42 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第六十七条（节选）　旅游主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_03816d55ea45_67 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "旅游主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_03816d55ea45_67 (e : Evidence) :
    review check_03816d55ea45_67 e = .matched ↔ supported check_03816d55ea45_67 e :=
  matched_iff check_03816d55ea45_67 e
example : tests check_03816d55ea45_67 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第六十六条（节选）　市容环卫主管部门或者其他有关部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_29d522835563_66 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市容环卫主管部门或者其他有关部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_29d522835563_66 (e : Evidence) :
    review check_29d522835563_66 e = .matched ↔ supported check_29d522835563_66 e :=
  matched_iff check_29d522835563_66 e
example : tests check_29d522835563_66 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十六条（节选）　国家机关工作人员在科普工作中不依法履行职责或者玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或者监察机关依法给予行政处分。
履职行为行政处分核对
-/
def check_beb278225c00_36 : Rule := ⟨"", "由其所在单位、上级主管部门或者监察机关依法给予行政处分", some "其所在单位、上级主管部门或者监察机关", none, .administrative,
    "国家机关工作人员在科普工作中不依法履行职责或者玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_beb278225c00_36 (e : Evidence) :
    review check_beb278225c00_36 e = .matched ↔ supported check_beb278225c00_36 e :=
  matched_iff check_beb278225c00_36 e
example : tests check_beb278225c00_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第三十九条（节选）　水行政、城市供水等部门和千岛湖配水供水工程建设管理单位的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，由有权机关按照管理权限给予处分。
履职行为处分核对
-/
def check_85b8c9d86de7_39 : Rule := ⟨"", "由有权机关按照管理权限给予处分", some "有权机关", none, .discipline,
    "水行政、城市供水等部门和千岛湖配水供水工程建设管理单位的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_85b8c9d86de7_39 (e : Evidence) :
    review check_85b8c9d86de7_39 e = .matched ↔ supported check_85b8c9d86de7_39 e :=
  matched_iff check_85b8c9d86de7_39 e
example : tests check_85b8c9d86de7_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二十九条（节选）　度假区管委会及其工作人员玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_88206e577cde_29 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "度假区管委会及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_88206e577cde_29 (e : Evidence) :
    review check_88206e577cde_29 e = .matched ↔ supported check_88206e577cde_29 e :=
  matched_iff check_88206e577cde_29 e
example : tests check_88206e577cde_29 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
