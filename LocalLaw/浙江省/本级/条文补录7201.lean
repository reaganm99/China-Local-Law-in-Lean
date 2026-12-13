import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十七条（节选）　海关实行以信用为基础的分类管理制度，
制度运行与推行核对
-/
def check_f257573178d3_17 : Rule :=
  ⟨"海关", .stated, "", .operate, none, "以信用为基础的分类管理制度"⟩
theorem rule_f257573178d3_17 (e : Evidence) :
    review check_f257573178d3_17 e = .matched ↔ confirmed check_f257573178d3_17 e :=
  matched_iff check_f257573178d3_17 e
example : tests check_f257573178d3_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十六条（节选）　建设单位对工程造价实施全过程管理，
制度运行与推行核对
-/
def check_a0174035763a_16 : Rule :=
  ⟨"建设单位对工程造价", .stated, "", .implement, none, "全过程管理"⟩
theorem rule_a0174035763a_16 (e : Evidence) :
    review check_a0174035763a_16 e = .matched ↔ confirmed check_a0174035763a_16 e :=
  matched_iff check_a0174035763a_16 e
example : tests check_a0174035763a_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三条（节选）　企业实行民主管理，
制度运行与推行核对
-/
def check_4bce3ffa604a_3 : Rule :=
  ⟨"企业", .stated, "", .operate, none, "民主管理"⟩
theorem rule_4bce3ffa604a_3 (e : Evidence) :
    review check_4bce3ffa604a_3 e = .matched ↔ confirmed check_4bce3ffa604a_3 e :=
  matched_iff check_4bce3ffa604a_3 e
example : tests check_4bce3ffa604a_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十六条（节选）　本省会同上海市、江苏省建立示范区统计制度与统计工作协作机制。
制度建设动作核对
-/
def check_e6b96dfa6709_16 : Rule :=
  ⟨"本省会同上海市、江苏省", .stated, "", .establish, none, "示范区统计制度与统计工作协作机制"⟩
theorem rule_e6b96dfa6709_16 (e : Evidence) :
    review check_e6b96dfa6709_16 e = .matched ↔ confirmed check_e6b96dfa6709_16 e :=
  matched_iff check_e6b96dfa6709_16 e
example : tests check_e6b96dfa6709_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十八条（节选）　本省与上海市、江苏省共同完善示范区统一的国土空间规划体系，
制度建设动作核对
-/
def check_e6b96dfa6709_18 : Rule :=
  ⟨"本省与上海市、江苏省", .stated, "共同", .improve, none, "示范区统一的国土空间规划体系"⟩
theorem rule_e6b96dfa6709_18 (e : Evidence) :
    review check_e6b96dfa6709_18 e = .matched ↔ confirmed check_e6b96dfa6709_18 e :=
  matched_iff check_e6b96dfa6709_18 e
example : tests check_e6b96dfa6709_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十六条（节选）　本省会同上海市、江苏省建立生态环境标准区域协同工作机制，
制度建设动作核对
-/
def check_e6b96dfa6709_26 : Rule :=
  ⟨"本省会同上海市、江苏省", .stated, "", .establish, none, "生态环境标准区域协同工作机制"⟩
theorem rule_e6b96dfa6709_26 (e : Evidence) :
    review check_e6b96dfa6709_26 e = .matched ↔ confirmed check_e6b96dfa6709_26 e :=
  matched_iff check_e6b96dfa6709_26 e
example : tests check_e6b96dfa6709_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第六条（节选）　在保护区内建立专业监察队伍保护管理与群众保护管理相结合的保护管理体系。
制度建设动作核对
-/
def check_c28bcea0a3d9_6 : Rule :=
  ⟨"在保护区内", .stated, "", .establish, none, "专业监察队伍保护管理与群众保护管理相结合的保护管理体系"⟩
theorem rule_c28bcea0a3d9_6 (e : Evidence) :
    review check_c28bcea0a3d9_6 e = .matched ↔ confirmed check_c28bcea0a3d9_6 e :=
  matched_iff check_c28bcea0a3d9_6 e
example : tests check_c28bcea0a3d9_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第六条（节选）　生态环境主管部门对本行政区域固体废物污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_309bb9be6370_6 : Rule :=
  ⟨"生态环境主管部门对本行政区域固体废物污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_309bb9be6370_6 (e : Evidence) :
    review check_309bb9be6370_6 e = .matched ↔ confirmed check_309bb9be6370_6 e :=
  matched_iff check_309bb9be6370_6 e
example : tests check_309bb9be6370_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第六条（节选）　县级以上人民政府应急管理部门对本行政区域内安全生产工作实施综合监督管理，
制度运行与推行核对
-/
def check_b5167ffa0dff_6 : Rule :=
  ⟨"县级以上人民政府应急管理部门对本行政区域内安全生产工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_b5167ffa0dff_6 (e : Evidence) :
    review check_b5167ffa0dff_6 e = .matched ↔ confirmed check_b5167ffa0dff_6 e :=
  matched_iff check_b5167ffa0dff_6 e
example : tests check_b5167ffa0dff_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二十八条（节选）　对运动员、裁判员实行注册管理。
制度运行与推行核对
-/
def check_f0cabe18ee21_28 : Rule :=
  ⟨"对运动员、裁判员", .stated, "", .operate, none, "注册管理"⟩
theorem rule_f0cabe18ee21_28 (e : Evidence) :
    review check_f0cabe18ee21_28 e = .matched ↔ confirmed check_f0cabe18ee21_28 e :=
  matched_iff check_f0cabe18ee21_28 e
example : tests check_f0cabe18ee21_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第十八条（节选）　民族地区优先实行资源有偿使用制度和生态补偿制度。
制度运行与推行核对
-/
def check_adda88e9c657_18 : Rule :=
  ⟨"民族地区优先", .stated, "", .operate, none, "资源有偿使用制度和生态补偿制度"⟩
theorem rule_adda88e9c657_18 (e : Evidence) :
    review check_adda88e9c657_18 e = .matched ↔ confirmed check_adda88e9c657_18 e :=
  matched_iff check_adda88e9c657_18 e
example : tests check_adda88e9c657_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十二条（节选）　广播电视台（站）的设立实行审批制度。
制度运行与推行核对
-/
def check_572cf33c114c_12 : Rule :=
  ⟨"广播电视台（站）的设立", .stated, "", .operate, none, "审批制度"⟩
theorem rule_572cf33c114c_12 (e : Evidence) :
    review check_572cf33c114c_12 e = .matched ↔ confirmed check_572cf33c114c_12 e :=
  matched_iff check_572cf33c114c_12 e
example : tests check_572cf33c114c_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十九条（节选）　建设工程实行保修制度。
制度运行与推行核对
-/
def check_8ef5f872e704_29 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "保修制度"⟩
theorem rule_8ef5f872e704_29 (e : Evidence) :
    review check_8ef5f872e704_29 e = .matched ↔ confirmed check_8ef5f872e704_29 e :=
  matched_iff check_8ef5f872e704_29 e
example : tests check_8ef5f872e704_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三十五条（节选）　省标准化主管部门会同省统计部门建立标准化统计监测制度，
制度建设动作核对
-/
def check_93dc882ded32_35 : Rule :=
  ⟨"省标准化主管部门会同省统计部门", .stated, "", .establish, none, "标准化统计监测制度"⟩
theorem rule_93dc882ded32_35 (e : Evidence) :
    review check_93dc882ded32_35 e = .matched ↔ confirmed check_93dc882ded32_35 e :=
  matched_iff check_93dc882ded32_35 e
example : tests check_93dc882ded32_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十二条（节选）　省人民政府建立标准化工作考核制度，
制度建设动作核对
-/
def check_93dc882ded32_52 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "标准化工作考核制度"⟩
theorem rule_93dc882ded32_52 (e : Evidence) :
    review check_93dc882ded32_52 e = .matched ↔ confirmed check_93dc882ded32_52 e :=
  matched_iff check_93dc882ded32_52 e
example : tests check_93dc882ded32_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第九条（节选）　森林资源实行公益林和商品林分类经营管理制度。
制度运行与推行核对
-/
def check_1c112990b7c6_9 : Rule :=
  ⟨"森林资源", .stated, "", .operate, none, "公益林和商品林分类经营管理制度"⟩
theorem rule_1c112990b7c6_9 (e : Evidence) :
    review check_1c112990b7c6_9 e = .matched ↔ confirmed check_1c112990b7c6_9 e :=
  matched_iff check_1c112990b7c6_9 e
example : tests check_1c112990b7c6_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第六条（节选）　残疾评定实行免费制度。
制度运行与推行核对
-/
def check_b8ea50ba8504_6 : Rule :=
  ⟨"残疾评定", .stated, "", .operate, none, "免费制度"⟩
theorem rule_b8ea50ba8504_6 (e : Evidence) :
    review check_b8ea50ba8504_6 e = .matched ↔ confirmed check_b8ea50ba8504_6 e :=
  matched_iff check_b8ea50ba8504_6 e
example : tests check_b8ea50ba8504_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第二十条（节选）　水文监测资料实行统一汇交制度。
制度运行与推行核对
-/
def check_611dfddf80fa_20 : Rule :=
  ⟨"水文监测资料", .stated, "", .operate, none, "统一汇交制度"⟩
theorem rule_611dfddf80fa_20 (e : Evidence) :
    review check_611dfddf80fa_20 e = .matched ↔ confirmed check_611dfddf80fa_20 e :=
  matched_iff check_611dfddf80fa_20 e
example : tests check_611dfddf80fa_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十二条（节选）　海塘建设依法实行项目法人制、招标投标制、工程监理制、合同管理制和工程质量责任制等制度。
制度运行与推行核对
-/
def check_6ee22d207577_12 : Rule :=
  ⟨"海塘建设", .stated, "依法", .operate, none, "项目法人制、招标投标制、工程监理制、合同管理制和工程质量责任制等制度"⟩
theorem rule_6ee22d207577_12 (e : Evidence) :
    review check_6ee22d207577_12 e = .matched ↔ confirmed check_6ee22d207577_12 e :=
  matched_iff check_6ee22d207577_12 e
example : tests check_6ee22d207577_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十一条（节选）　渔业船舶实行安全生产责任制。
制度运行与推行核对
-/
def check_2b02537c1054_31 : Rule :=
  ⟨"渔业船舶", .stated, "", .operate, none, "安全生产责任制"⟩
theorem rule_2b02537c1054_31 (e : Evidence) :
    review check_2b02537c1054_31 e = .matched ↔ confirmed check_2b02537c1054_31 e :=
  matched_iff check_2b02537c1054_31 e
example : tests check_2b02537c1054_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五条（节选）　生态环境主管部门会同同级有关部门建立健全生态环境保护协作机制，
制度建立和完善分项核对
-/
def check_2f965052cd82_5 : Rule :=
  ⟨"生态环境主管部门会同同级有关部门", .stated, "", .establish, (some .strengthen), "生态环境保护协作机制"⟩
theorem rule_2f965052cd82_5 (e : Evidence) :
    review check_2f965052cd82_5 e = .matched ↔ confirmed check_2f965052cd82_5 e :=
  matched_iff check_2f965052cd82_5 e
example : tests check_2f965052cd82_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第八条（节选）　社会救助资金实行专项管理，
制度运行与推行核对
-/
def check_f99aa438d81a_8 : Rule :=
  ⟨"社会救助资金", .stated, "", .operate, none, "专项管理"⟩
theorem rule_f99aa438d81a_8 (e : Evidence) :
    review check_f99aa438d81a_8 e = .matched ↔ confirmed check_f99aa438d81a_8 e :=
  matched_iff check_f99aa438d81a_8 e
example : tests check_f99aa438d81a_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十七条（节选）　自然灾害救助实行属地管理，
制度运行与推行核对
-/
def check_f99aa438d81a_17 : Rule :=
  ⟨"自然灾害救助", .stated, "", .operate, none, "属地管理"⟩
theorem rule_f99aa438d81a_17 (e : Evidence) :
    review check_f99aa438d81a_17 e = .matched ↔ confirmed check_f99aa438d81a_17 e :=
  matched_iff check_f99aa438d81a_17 e
example : tests check_f99aa438d81a_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第八条（节选）　本省建立健全科技安全工作协调机制，
制度建立和完善分项核对
-/
def check_84498656d85e_8 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "科技安全工作协调机制"⟩
theorem rule_84498656d85e_8 (e : Evidence) :
    review check_84498656d85e_8 e = .matched ↔ confirmed check_84498656d85e_8 e :=
  matched_iff check_84498656d85e_8 e
example : tests check_84498656d85e_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第十六条（节选）　本省建立和完善科研攻关协调机制，
制度建立和完善分项核对
-/
def check_84498656d85e_16 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .improve), "科研攻关协调机制"⟩
theorem rule_84498656d85e_16 (e : Evidence) :
    review check_84498656d85e_16 e = .matched ↔ confirmed check_84498656d85e_16 e :=
  matched_iff check_84498656d85e_16 e
example : tests check_84498656d85e_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第十二条（节选）　本省建立红色资源名录制度，
制度建设动作核对
-/
def check_a0a93f3d2fce_12 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "红色资源名录制度"⟩
theorem rule_a0a93f3d2fce_12 (e : Evidence) :
    review check_a0a93f3d2fce_12 e = .matched ↔ confirmed check_a0a93f3d2fce_12 e :=
  matched_iff check_a0a93f3d2fce_12 e
example : tests check_a0a93f3d2fce_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十一条（节选）　蚕种生产、经营实行许可制度。
制度运行与推行核对
-/
def check_ea62e8493e30_11 : Rule :=
  ⟨"蚕种生产、经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_ea62e8493e30_11 (e : Evidence) :
    review check_ea62e8493e30_11 e = .matched ↔ confirmed check_ea62e8493e30_11 e :=
  matched_iff check_ea62e8493e30_11 e
example : tests check_ea62e8493e30_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十六条（节选）　街道居民议事组织成员的产生实行民主推荐制度。
制度运行与推行核对
-/
def check_ce53aa3e66e1_16 : Rule :=
  ⟨"街道居民议事组织成员的产生", .stated, "", .operate, none, "民主推荐制度"⟩
theorem rule_ce53aa3e66e1_16 (e : Evidence) :
    review check_ce53aa3e66e1_16 e = .matched ↔ confirmed check_ce53aa3e66e1_16 e :=
  matched_iff check_ce53aa3e66e1_16 e
example : tests check_ce53aa3e66e1_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
