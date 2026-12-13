import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十六条（节选）　管委会对地质公园的保护、利用实行统一管理，
制度运行与推行核对
-/
def check_c8471662bcb3_26 : Rule :=
  ⟨"管委会对地质公园的保护、利用", .stated, "", .operate, none, "统一管理"⟩
theorem rule_c8471662bcb3_26 (e : Evidence) :
    review check_c8471662bcb3_26 e = .matched ↔ confirmed check_c8471662bcb3_26 e :=
  matched_iff check_c8471662bcb3_26 e
example : tests check_c8471662bcb3_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十六条（节选）　县级以上人民政府有关部门应当依法建立主管行业领域中介机构的日常监管、惩戒等机制，
制度建设动作核对
-/
def check_d525f3e32ae3_66 : Rule :=
  ⟨"县级以上人民政府有关部门", .duty, "依法", .establish, none, "主管行业领域中介机构的日常监管、惩戒等机制"⟩
theorem rule_d525f3e32ae3_66 (e : Evidence) :
    review check_d525f3e32ae3_66 e = .matched ↔ confirmed check_d525f3e32ae3_66 e :=
  matched_iff check_d525f3e32ae3_66 e
example : tests check_d525f3e32ae3_66 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十四条（节选）　公路建设工程实行全面质量监督管理制度。
制度运行与推行核对
-/
def check_847340ced319_14 : Rule :=
  ⟨"公路建设工程", .stated, "", .operate, none, "全面质量监督管理制度"⟩
theorem rule_847340ced319_14 (e : Evidence) :
    review check_847340ced319_14 e = .matched ↔ confirmed check_847340ced319_14 e :=
  matched_iff check_847340ced319_14 e
example : tests check_847340ced319_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十七条（节选）　公路管理机构对收费公路实施统一的路政管理。
制度运行与推行核对
-/
def check_847340ced319_37 : Rule :=
  ⟨"公路管理机构对收费公路", .stated, "", .implement, none, "统一的路政管理"⟩
theorem rule_847340ced319_37 (e : Evidence) :
    review check_847340ced319_37 e = .matched ↔ confirmed check_847340ced319_37 e :=
  matched_iff check_847340ced319_37 e
example : tests check_847340ced319_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第十五条（节选）　农产品气候品质评价实行目录管理制度。
制度运行与推行核对
-/
def check_d1fd2b37119a_15 : Rule :=
  ⟨"农产品气候品质评价", .stated, "", .operate, none, "目录管理制度"⟩
theorem rule_d1fd2b37119a_15 (e : Evidence) :
    review check_d1fd2b37119a_15 e = .matched ↔ confirmed check_d1fd2b37119a_15 e :=
  matched_iff check_d1fd2b37119a_15 e
example : tests check_d1fd2b37119a_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十九条（节选）　农业用水实行总量控制、定额管理，
制度运行与推行核对
-/
def check_342de8a767b8_29 : Rule :=
  ⟨"农业用水", .stated, "", .operate, none, "总量控制、定额管理"⟩
theorem rule_342de8a767b8_29 (e : Evidence) :
    review check_342de8a767b8_29 e = .matched ↔ confirmed check_342de8a767b8_29 e :=
  matched_iff check_342de8a767b8_29 e
example : tests check_342de8a767b8_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十七条（节选）　供热经营实行许可证制度。
制度运行与推行核对
-/
def check_4e963ceef32e_17 : Rule :=
  ⟨"供热经营", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_4e963ceef32e_17 (e : Evidence) :
    review check_4e963ceef32e_17 e = .matched ↔ confirmed check_4e963ceef32e_17 e :=
  matched_iff check_4e963ceef32e_17 e
example : tests check_4e963ceef32e_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十八条（节选）　设区的市级以上人民政府生态环境主管部门会同气象等有关部门建立健全本行政区域重污染天气监测预警、会商和信息通报等机制，
制度建立和完善分项核对
-/
def check_97badc8bd6e7_58 : Rule :=
  ⟨"设区的市级以上人民政府生态环境主管部门会同气象等有关部门", .stated, "", .establish, (some .strengthen), "本行政区域重污染天气监测预警、会商和信息通报等机制"⟩
theorem rule_97badc8bd6e7_58 (e : Evidence) :
    review check_97badc8bd6e7_58 e = .matched ↔ confirmed check_97badc8bd6e7_58 e :=
  matched_iff check_97badc8bd6e7_58 e
example : tests check_97badc8bd6e7_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十四条（节选）　文明单位命名和晋档升级实行逐级申报推荐和动态命名管理。
制度运行与推行核对
-/
def check_199f3cada03f_14 : Rule :=
  ⟨"文明单位命名和晋档升级", .stated, "", .operate, none, "逐级申报推荐和动态命名管理"⟩
theorem rule_199f3cada03f_14 (e : Evidence) :
    review check_199f3cada03f_14 e = .matched ↔ confirmed check_199f3cada03f_14 e :=
  matched_iff check_199f3cada03f_14 e
example : tests check_199f3cada03f_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十条（节选）　残疾人联合会应当建立、健全监督检查制度，
制度建立和完善分项核对
-/
def check_0c10d98d54c1_50 : Rule :=
  ⟨"残疾人联合会", .duty, "", .establish, (some .strengthen), "监督检查制度"⟩
theorem rule_0c10d98d54c1_50 (e : Evidence) :
    review check_0c10d98d54c1_50 e = .matched ↔ confirmed check_0c10d98d54c1_50 e :=
  matched_iff check_0c10d98d54c1_50 e
example : tests check_0c10d98d54c1_50 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十三条（节选）　公众气象信息传播服务实行质量评价制度。
制度运行与推行核对
-/
def check_c50aadf5543a_23 : Rule :=
  ⟨"公众气象信息传播服务", .stated, "", .operate, none, "质量评价制度"⟩
theorem rule_c50aadf5543a_23 (e : Evidence) :
    review check_c50aadf5543a_23 e = .matched ↔ confirmed check_c50aadf5543a_23 e :=
  matched_iff check_c50aadf5543a_23 e
example : tests check_c50aadf5543a_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十八条（节选）　非公众气象信息服务单位实行信用评价制度。
制度运行与推行核对
-/
def check_c50aadf5543a_28 : Rule :=
  ⟨"非公众气象信息服务单位", .stated, "", .operate, none, "信用评价制度"⟩
theorem rule_c50aadf5543a_28 (e : Evidence) :
    review check_c50aadf5543a_28 e = .matched ↔ confirmed check_c50aadf5543a_28 e :=
  matched_iff check_c50aadf5543a_28 e
example : tests check_c50aadf5543a_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十条（节选）　爱国卫生工作实行目标管理制度。
制度运行与推行核对
-/
def check_7ef417de5629_10 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "目标管理制度"⟩
theorem rule_7ef417de5629_10 (e : Evidence) :
    review check_7ef417de5629_10 e = .matched ↔ confirmed check_7ef417de5629_10 e :=
  matched_iff check_7ef417de5629_10 e
example : tests check_7ef417de5629_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第十六条（节选）　用水实行计量收费和超定额累进加价制度，
制度运行与推行核对
-/
def check_98188cfec13d_16 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "计量收费和超定额累进加价制度"⟩
theorem rule_98188cfec13d_16 (e : Evidence) :
    review check_98188cfec13d_16 e = .matched ↔ confirmed check_98188cfec13d_16 e :=
  matched_iff check_98188cfec13d_16 e
example : tests check_98188cfec13d_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第四十八条（节选）　公共机构车辆应当实行编制管理，
制度运行与推行核对
-/
def check_bfb2189f743e_48 : Rule :=
  ⟨"公共机构车辆", .duty, "", .operate, none, "编制管理"⟩
theorem rule_bfb2189f743e_48 (e : Evidence) :
    review check_bfb2189f743e_48 e = .matched ↔ confirmed check_bfb2189f743e_48 e :=
  matched_iff check_bfb2189f743e_48 e
example : tests check_bfb2189f743e_48 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

end LocalLaw.Supplement
