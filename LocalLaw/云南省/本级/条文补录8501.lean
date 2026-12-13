import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第二条（节选）　本省企业、事业单位在职专业技术人员的继续教育适用本条例。
直接适用与事项核对
-/
def check_8d91c83b2b61_2 : Rule :=
  ⟨none, "本省企业、事业单位在职专业技术人员的继续教育", .direct, "本条例", false⟩
theorem rule_8d91c83b2b61_2 (e : Evidence) :
    review check_8d91c83b2b61_2 e = expected check_8d91c83b2b61_2 ↔ applies check_8d91c83b2b61_2 e :=
  conclusion_iff check_8d91c83b2b61_2 e
example : tests check_8d91c83b2b61_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第二条（节选）　本省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动，适用本条例。
直接适用与事项核对
-/
def check_c42008274b45_2 : Rule :=
  ⟨some "本省行政区域内", "全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", .direct, "本条例", false⟩
theorem rule_c42008274b45_2 (e : Evidence) :
    review check_c42008274b45_2 e = expected check_c42008274b45_2 ↔ applies check_c42008274b45_2 e :=
  conclusion_iff check_c42008274b45_2 e
example : tests check_c42008274b45_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第三条（节选）　省人大常委会对其权限范围内的国家机关工作人员的任免事项，适用本办法。
直接适用与事项核对
-/
def check_07c036b9f43e_3 : Rule :=
  ⟨none, "省人大常委会对其权限范围内的国家机关工作人员的任免事项", .direct, "本办法", false⟩
theorem rule_07c036b9f43e_3 (e : Evidence) :
    review check_07c036b9f43e_3 e = expected check_07c036b9f43e_3 ↔ applies check_07c036b9f43e_3 e :=
  conclusion_iff check_07c036b9f43e_3 e
example : tests check_07c036b9f43e_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十九条（节选）　州（市）、县（市、区）人民代表大会常务委员会对本行政区域内经济工作的监督，可以参照本条例执行。
可选参照与事项核对
-/
def check_45e8c844b237_29 : Rule :=
  ⟨none, "州（市）、县（市、区）人民代表大会常务委员会对本行政区域内经济工作的监督", .optional, "本条例执行", false⟩
theorem rule_45e8c844b237_29 (e : Evidence) :
    review check_45e8c844b237_29 e = expected check_45e8c844b237_29 ↔ applies check_45e8c844b237_29 e :=
  conclusion_iff check_45e8c844b237_29 e
example : tests check_45e8c844b237_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二条（节选）　民办非企业单位及其工会参照本条例执行。
参照执行与事项核对
-/
def check_7f8c9d6542a0_2 : Rule :=
  ⟨none, "民办非企业单位及其工会", .byReference, "本条例执行", false⟩
theorem rule_7f8c9d6542a0_2 (e : Evidence) :
    review check_7f8c9d6542a0_2 e = expected check_7f8c9d6542a0_2 ↔ applies check_7f8c9d6542a0_2 e :=
  conclusion_iff check_7f8c9d6542a0_2 e
example : tests check_7f8c9d6542a0_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二条（节选）　本省行政区域内企业工资集体协商，签订工资专项集体合同，适用本条例。
直接适用与事项核对
-/
def check_0cffaca70271_2 : Rule :=
  ⟨some "本省行政区域内", "企业工资集体协商，签订工资专项集体合同", .direct, "本条例", false⟩
theorem rule_0cffaca70271_2 (e : Evidence) :
    review check_0cffaca70271_2 e = expected check_0cffaca70271_2 ↔ applies check_0cffaca70271_2 e :=
  conclusion_iff check_0cffaca70271_2 e
example : tests check_0cffaca70271_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四十九条（节选）　在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的，参照本条例执行。
参照执行与事项核对
-/
def check_1e78d0a27883_49 : Rule :=
  ⟨none, "在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的", .byReference, "本条例执行", false⟩
theorem rule_1e78d0a27883_49 (e : Evidence) :
    review check_1e78d0a27883_49 e = expected check_1e78d0a27883_49 ↔ applies check_1e78d0a27883_49 e :=
  conclusion_iff check_1e78d0a27883_49 e
example : tests check_1e78d0a27883_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二条（节选）　在本省城市规划区外国有土地上从事房地产开发、房地产交易，实施房地产管理，参照本条例执行。
参照执行与事项核对
-/
def check_0b2ce50a859b_2 : Rule :=
  ⟨none, "在本省城市规划区外国有土地上从事房地产开发、房地产交易，实施房地产管理", .byReference, "本条例执行", false⟩
theorem rule_0b2ce50a859b_2 (e : Evidence) :
    review check_0b2ce50a859b_2 e = expected check_0b2ce50a859b_2 ↔ applies check_0b2ce50a859b_2 e :=
  conclusion_iff check_0b2ce50a859b_2 e
example : tests check_0b2ce50a859b_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第四十条（节选）　法定劳动年龄内的城镇未雇工个体工商户及城镇其他从业劳动者，自愿参加失业保险，缴纳的失业保险费和在失业后享受的失业保险待遇，参照本条例规定执行。
参照执行与事项核对
-/
def check_5613db692789_40 : Rule :=
  ⟨none, "法定劳动年龄内的城镇未雇工个体工商户及城镇其他从业劳动者，自愿参加失业保险，缴纳的失业保险费和在失业后享受的失业保险待遇", .byReference, "本条例规定执行", false⟩
theorem rule_5613db692789_40 (e : Evidence) :
    review check_5613db692789_40 e = expected check_5613db692789_40 ↔ applies check_5613db692789_40 e :=
  conclusion_iff check_5613db692789_40 e
example : tests check_5613db692789_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十二条（节选）　家属委员会的设立、成员的产生等事项，参照本办法的有关规定执行。
参照执行与事项核对
-/
def check_ec663dc1983d_22 : Rule :=
  ⟨none, "家属委员会的设立、成员的产生等事项", .byReference, "本办法的有关规定执行", true⟩
theorem rule_ec663dc1983d_22 (e : Evidence) :
    review check_ec663dc1983d_22 e = expected check_ec663dc1983d_22 ↔ applies check_ec663dc1983d_22 e :=
  conclusion_iff check_ec663dc1983d_22 e
example : tests check_ec663dc1983d_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十四条（节选）　本办法适用于乡、民族乡人民政府所在地设立的居民委员会。
直接适用与事项核对
-/
def check_ec663dc1983d_24 : Rule :=
  ⟨none, "乡、民族乡人民政府所在地设立的居民委员会", .direct, "本办法", false⟩
theorem rule_ec663dc1983d_24 (e : Evidence) :
    review check_ec663dc1983d_24 e = expected check_ec663dc1983d_24 ↔ applies check_ec663dc1983d_24 e :=
  conclusion_iff check_ec663dc1983d_24 e
example : tests check_ec663dc1983d_24 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第三十条（节选）　香港、澳门特别行政区居民及外籍华人居住在本省的眷属，参照本办法执行。
参照执行与事项核对
-/
def check_e50a3e8d0d6a_30 : Rule :=
  ⟨none, "香港、澳门特别行政区居民及外籍华人居住在本省的眷属", .byReference, "本办法执行", false⟩
theorem rule_e50a3e8d0d6a_30 (e : Evidence) :
    review check_e50a3e8d0d6a_30 e = expected check_e50a3e8d0d6a_30 ↔ applies check_e50a3e8d0d6a_30 e :=
  conclusion_iff check_e50a3e8d0d6a_30 e
example : tests check_e50a3e8d0d6a_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二条（节选）　本规定适用于在本省各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_de55a09ceed6_2 : Rule :=
  ⟨none, "在本省各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本规定", false⟩
theorem rule_de55a09ceed6_2 (e : Evidence) :
    review check_de55a09ceed6_2 e = expected check_de55a09ceed6_2 ↔ applies check_de55a09ceed6_2 e :=
  conclusion_iff check_de55a09ceed6_2 e
example : tests check_de55a09ceed6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第三条（节选）　建设工程项目在可行性研究报告批准前的阶段不适用本条例。
排除适用与事项核对
-/
def check_573adf6dec53_3 : Rule :=
  ⟨none, "建设工程项目在可行性研究报告批准前的阶段", .exclude, "本条例", false⟩
theorem rule_573adf6dec53_3 (e : Evidence) :
    review check_573adf6dec53_3 e = expected check_573adf6dec53_3 ↔ applies check_573adf6dec53_3 e :=
  conclusion_iff check_573adf6dec53_3 e
example : tests check_573adf6dec53_3 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二条（节选）　凡在本省行政区域内从事技术开发、技术转让、技术咨询、技术服务、技术承包等技术贸易活动的公民、法人和其他组织，均适用本条例。
直接适用与事项核对
-/
def check_082ac1a05497_2 : Rule :=
  ⟨some "凡在本省行政区域内", "从事技术开发、技术转让、技术咨询、技术服务、技术承包等技术贸易活动的公民、法人和其他组织", .direct, "本条例", false⟩
theorem rule_082ac1a05497_2 (e : Evidence) :
    review check_082ac1a05497_2 e = expected check_082ac1a05497_2 ↔ applies check_082ac1a05497_2 e :=
  conclusion_iff check_082ac1a05497_2 e
example : tests check_082ac1a05497_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二条（节选）　本省行政区域内城市市区以外的森林火灾的预防和扑救适用本条例。
直接适用与事项核对
-/
def check_329dec0875f5_2 : Rule :=
  ⟨some "本省行政区域内", "城市市区以外的森林火灾的预防和扑救", .direct, "本条例", false⟩
theorem rule_329dec0875f5_2 (e : Evidence) :
    review check_329dec0875f5_2 e = expected check_329dec0875f5_2 ↔ applies check_329dec0875f5_2 e :=
  conclusion_iff check_329dec0875f5_2 e
example : tests check_329dec0875f5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第五十二条（节选）　玉溪市各县的城市管理可以参照本条例执行。
可选参照与事项核对
-/
def check_b9e686adc1df_52 : Rule :=
  ⟨none, "玉溪市各县的城市管理", .optional, "本条例执行", false⟩
theorem rule_b9e686adc1df_52 (e : Evidence) :
    review check_b9e686adc1df_52 e = expected check_b9e686adc1df_52 ↔ applies check_b9e686adc1df_52 e :=
  conclusion_iff check_b9e686adc1df_52 e
example : tests check_b9e686adc1df_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第二条（节选）　本条例适用于丽江市、迪庆州和其他有纳西族聚居的有关县（市、区）行政区域内纳西族东巴文化的保护、传承、利用和管理。
直接适用与事项核对
-/
def check_74fbb3b67dc7_2 : Rule :=
  ⟨none, "丽江市、迪庆州和其他有纳西族聚居的有关县（市、区）行政区域内纳西族东巴文化的保护、传承、利用和管理", .direct, "本条例", false⟩
theorem rule_74fbb3b67dc7_2 (e : Evidence) :
    review check_74fbb3b67dc7_2 e = expected check_74fbb3b67dc7_2 ↔ applies check_74fbb3b67dc7_2 e :=
  conclusion_iff check_74fbb3b67dc7_2 e
example : tests check_74fbb3b67dc7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第三条（节选）　凡在本省行政区域内实施的行政事业性收费适用本条例。
直接适用与事项核对
-/
def check_fc47210bdaa4_3 : Rule :=
  ⟨some "凡在本省行政区域内", "实施的行政事业性收费", .direct, "本条例", false⟩
theorem rule_fc47210bdaa4_3 (e : Evidence) :
    review check_fc47210bdaa4_3 e = expected check_fc47210bdaa4_3 ↔ applies check_fc47210bdaa4_3 e :=
  conclusion_iff check_fc47210bdaa4_3 e
example : tests check_fc47210bdaa4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第十一条（节选）　补选我省出缺的全国人民代表大会代表，参照本办法执行。
参照执行与事项核对
-/
def check_e154f41831cd_11 : Rule :=
  ⟨none, "补选我省出缺的全国人民代表大会代表", .byReference, "本办法执行", false⟩
theorem rule_e154f41831cd_11 (e : Evidence) :
    review check_e154f41831cd_11 e = expected check_e154f41831cd_11 ↔ applies check_e154f41831cd_11 e :=
  conclusion_iff check_e154f41831cd_11 e
example : tests check_e154f41831cd_11 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第三条（节选）　龙陵黄龙玉资源的勘查、开采、加工、销售及其管理活动，适用本条例。
直接适用与事项核对
-/
def check_abaa2ad4b8a0_3 : Rule :=
  ⟨none, "龙陵黄龙玉资源的勘查、开采、加工、销售及其管理活动", .direct, "本条例", false⟩
theorem rule_abaa2ad4b8a0_3 (e : Evidence) :
    review check_abaa2ad4b8a0_3 e = expected check_abaa2ad4b8a0_3 ↔ applies check_abaa2ad4b8a0_3 e :=
  conclusion_iff check_abaa2ad4b8a0_3 e
example : tests check_abaa2ad4b8a0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
