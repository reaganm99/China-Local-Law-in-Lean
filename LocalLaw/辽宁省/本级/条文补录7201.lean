import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第二十一条（节选）　工程供水实行年基本水费保护制度。
制度运行与推行核对
-/
def check_16a55e2d1ea0_21 : Rule :=
  ⟨"工程供水", .stated, "", .operate, none, "年基本水费保护制度"⟩
theorem rule_16a55e2d1ea0_21 (e : Evidence) :
    review check_16a55e2d1ea0_21 e = .matched ↔ confirmed check_16a55e2d1ea0_21 e :=
  matched_iff check_16a55e2d1ea0_21 e
example : tests check_16a55e2d1ea0_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第八条（节选）　省、市、县人民政府建立健全就业公共服务体系，
制度建立和完善分项核对
-/
def check_7dddee3249dd_8 : Rule :=
  ⟨"省、市、县人民政府", .stated, "", .establish, (some .strengthen), "就业公共服务体系"⟩
theorem rule_7dddee3249dd_8 (e : Evidence) :
    review check_7dddee3249dd_8 e = .matched ↔ confirmed check_7dddee3249dd_8 e :=
  matched_iff check_7dddee3249dd_8 e
example : tests check_7dddee3249dd_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十条（节选）　征兵体检实行岗位责任制，
制度运行与推行核对
-/
def check_766e483c27e4_10 : Rule :=
  ⟨"征兵体检", .stated, "", .operate, none, "岗位责任制"⟩
theorem rule_766e483c27e4_10 (e : Evidence) :
    review check_766e483c27e4_10 e = .matched ↔ confirmed check_766e483c27e4_10 e :=
  matched_iff check_766e483c27e4_10 e
example : tests check_766e483c27e4_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十六条（节选）　集体资产实行民主管理。
制度运行与推行核对
-/
def check_5695f3c00412_16 : Rule :=
  ⟨"集体资产", .stated, "", .operate, none, "民主管理"⟩
theorem rule_5695f3c00412_16 (e : Evidence) :
    review check_5695f3c00412_16 e = .matched ↔ confirmed check_5695f3c00412_16 e :=
  matched_iff check_5695f3c00412_16 e
example : tests check_5695f3c00412_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十六条（节选）　制定机关建立健全常态化清理工作机制，
制度建立和完善分项核对
-/
def check_21c4442da8a2_16 : Rule :=
  ⟨"制定机关", .stated, "", .establish, (some .strengthen), "常态化清理工作机制"⟩
theorem rule_21c4442da8a2_16 (e : Evidence) :
    review check_21c4442da8a2_16 e = .matched ↔ confirmed check_21c4442da8a2_16 e :=
  matched_iff check_21c4442da8a2_16 e
example : tests check_21c4442da8a2_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第二十一条（节选）　燃气经营实行许可证制度，
制度运行与推行核对
-/
def check_94644be9d427_21 : Rule :=
  ⟨"燃气经营", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_94644be9d427_21 (e : Evidence) :
    review check_94644be9d427_21 e = .matched ↔ confirmed check_94644be9d427_21 e :=
  matched_iff check_94644be9d427_21 e
example : tests check_94644be9d427_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十八条（节选）　本省实行数据安全责任制。
制度运行与推行核对
-/
def check_7cf02a14d973_38 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "数据安全责任制"⟩
theorem rule_7cf02a14d973_38 (e : Evidence) :
    review check_7cf02a14d973_38 e = .matched ↔ confirmed check_7cf02a14d973_38 e :=
  matched_iff check_7cf02a14d973_38 e
example : tests check_7cf02a14d973_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十六条（节选）　省人民政府建立土地督察制度，
制度建设动作核对
-/
def check_95eea9813571_26 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "土地督察制度"⟩
theorem rule_95eea9813571_26 (e : Evidence) :
    review check_95eea9813571_26 e = .matched ↔ confirmed check_95eea9813571_26 e :=
  matched_iff check_95eea9813571_26 e
example : tests check_95eea9813571_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第五条（节选）　建设工程质量实行政府监督、社会监理和企业保证相结合的制度。
制度运行与推行核对
-/
def check_9b8b0c46fd08_5 : Rule :=
  ⟨"建设工程质量", .stated, "", .operate, none, "政府监督、社会监理和企业保证相结合的制度"⟩
theorem rule_9b8b0c46fd08_5 (e : Evidence) :
    review check_9b8b0c46fd08_5 e = .matched ↔ confirmed check_9b8b0c46fd08_5 e :=
  matched_iff check_9b8b0c46fd08_5 e
example : tests check_9b8b0c46fd08_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十四条（节选）　城市设置的弃土（石、渣）场应当实行严格的水土保持监督管理制度，
制度运行与推行核对
-/
def check_f7223c0aa50d_24 : Rule :=
  ⟨"城市设置的弃土（石、渣）场", .duty, "", .operate, none, "严格的水土保持监督管理制度"⟩
theorem rule_f7223c0aa50d_24 (e : Evidence) :
    review check_f7223c0aa50d_24 e = .matched ↔ confirmed check_f7223c0aa50d_24 e :=
  matched_iff check_f7223c0aa50d_24 e
example : tests check_f7223c0aa50d_24 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十八条（节选）　水文监测资料实行统一汇交制度。
制度运行与推行核对
-/
def check_5448d1d67fce_18 : Rule :=
  ⟨"水文监测资料", .stated, "", .operate, none, "统一汇交制度"⟩
theorem rule_5448d1d67fce_18 (e : Evidence) :
    review check_5448d1d67fce_18 e = .matched ↔ confirmed check_5448d1d67fce_18 e :=
  matched_iff check_5448d1d67fce_18 e
example : tests check_5448d1d67fce_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第七条（节选）　省、市、县人民政府应当实行水环境保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_759fe2726129_7 : Rule :=
  ⟨"省、市、县人民政府", .duty, "", .operate, none, "水环境保护目标责任制和考核评价制度"⟩
theorem rule_759fe2726129_7 (e : Evidence) :
    review check_759fe2726129_7 e = .matched ↔ confirmed check_759fe2726129_7 e :=
  matched_iff check_759fe2726129_7 e
example : tests check_759fe2726129_7 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第六条（节选）　煤矿企业实行全员安全生产责任制度，
制度运行与推行核对
-/
def check_80cae21d12f7_6 : Rule :=
  ⟨"煤矿企业", .stated, "", .operate, none, "全员安全生产责任制度"⟩
theorem rule_80cae21d12f7_6 (e : Evidence) :
    review check_80cae21d12f7_6 e = .matched ↔ confirmed check_80cae21d12f7_6 e :=
  matched_iff check_80cae21d12f7_6 e
example : tests check_80cae21d12f7_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十二条（节选）　城市各单位实行门前绿化、卫生、秩序责任制和扫雪、周末卫生日等制度。
制度运行与推行核对
-/
def check_e67428e3329d_12 : Rule :=
  ⟨"城市各单位", .stated, "", .operate, none, "门前绿化、卫生、秩序责任制和扫雪、周末卫生日等制度"⟩
theorem rule_e67428e3329d_12 (e : Evidence) :
    review check_e67428e3329d_12 e = .matched ↔ confirmed check_e67428e3329d_12 e :=
  matched_iff check_e67428e3329d_12 e
example : tests check_e67428e3329d_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十九条（节选）　爱国卫生工作实行专业监督和群众监督相结合的制度。
制度运行与推行核对
-/
def check_e67428e3329d_19 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "专业监督和群众监督相结合的制度"⟩
theorem rule_e67428e3329d_19 (e : Evidence) :
    review check_e67428e3329d_19 e = .matched ↔ confirmed check_e67428e3329d_19 e :=
  matched_iff check_e67428e3329d_19 e
example : tests check_e67428e3329d_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第十条（节选）　公共信用信息实行目录管理制度。
制度运行与推行核对
-/
def check_3605e77d032a_10 : Rule :=
  ⟨"公共信用信息", .stated, "", .operate, none, "目录管理制度"⟩
theorem rule_3605e77d032a_10 (e : Evidence) :
    review check_3605e77d032a_10 e = .matched ↔ confirmed check_3605e77d032a_10 e :=
  matched_iff check_3605e77d032a_10 e
example : tests check_3605e77d032a_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十三条（节选）　省、市、县人民政府及其有关部门建立健全职业教育服务和保障体系，
制度建立和完善分项核对
-/
def check_b0b24fbeb586_53 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", .stated, "", .establish, (some .strengthen), "职业教育服务和保障体系"⟩
theorem rule_b0b24fbeb586_53 (e : Evidence) :
    review check_b0b24fbeb586_53 e = .matched ↔ confirmed check_b0b24fbeb586_53 e :=
  matched_iff check_b0b24fbeb586_53 e
example : tests check_b0b24fbeb586_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十三条（节选）　稳步推行按用热量计量收费制度，
制度运行与推行核对
-/
def check_4aae65160395_23 : Rule :=
  ⟨"稳步", .stated, "", .promote, none, "按用热量计量收费制度"⟩
theorem rule_4aae65160395_23 (e : Evidence) :
    review check_4aae65160395_23 e = .matched ↔ confirmed check_4aae65160395_23 e :=
  matched_iff check_4aae65160395_23 e
example : tests check_4aae65160395_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第七条（节选）　信息系统实行安全等级保护制度。
制度运行与推行核对
-/
def check_f66d40c6aacc_7 : Rule :=
  ⟨"信息系统", .stated, "", .operate, none, "安全等级保护制度"⟩
theorem rule_f66d40c6aacc_7 (e : Evidence) :
    review check_f66d40c6aacc_7 e = .matched ↔ confirmed check_f66d40c6aacc_7 e :=
  matched_iff check_f66d40c6aacc_7 e
example : tests check_f66d40c6aacc_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
