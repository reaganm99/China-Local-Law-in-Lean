import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十四条（节选）　继续教育实行证书登记制度。
制度运行与推行核对
-/
def check_580fd4d878e2_14 : Rule :=
  ⟨"继续教育", .stated, "", .operate, none, "证书登记制度"⟩
theorem rule_580fd4d878e2_14 (e : Evidence) :
    review check_580fd4d878e2_14 e = .matched ↔ confirmed check_580fd4d878e2_14 e :=
  matched_iff check_580fd4d878e2_14 e
example : tests check_580fd4d878e2_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十六条（节选）　对继续教育效果实行评估制度。
制度运行与推行核对
-/
def check_580fd4d878e2_16 : Rule :=
  ⟨"对继续教育效果", .stated, "", .operate, none, "评估制度"⟩
theorem rule_580fd4d878e2_16 (e : Evidence) :
    review check_580fd4d878e2_16 e = .matched ↔ confirmed check_580fd4d878e2_16 e :=
  matched_iff check_580fd4d878e2_16 e
example : tests check_580fd4d878e2_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第七条（节选）　乡、镇人民政府实行目标管理责任制、工作人员岗位责任制和干部考核、评比、奖惩制度。
制度运行与推行核对
-/
def check_3612aca98493_7 : Rule :=
  ⟨"乡、镇人民政府", .stated, "", .operate, none, "目标管理责任制、工作人员岗位责任制和干部考核、评比、奖惩制度"⟩
theorem rule_3612aca98493_7 (e : Evidence) :
    review check_3612aca98493_7 e = .matched ↔ confirmed check_3612aca98493_7 e :=
  matched_iff check_3612aca98493_7 e
example : tests check_3612aca98493_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第八条（节选）　自治区对产品质量实行监督检查制度。
制度运行与推行核对
-/
def check_1b117e7da3da_8 : Rule :=
  ⟨"自治区对产品质量", .stated, "", .operate, none, "监督检查制度"⟩
theorem rule_1b117e7da3da_8 (e : Evidence) :
    review check_1b117e7da3da_8 e = .matched ↔ confirmed check_1b117e7da3da_8 e :=
  matched_iff check_1b117e7da3da_8 e
example : tests check_1b117e7da3da_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第六条（节选）　县级以上人民政府生态环境主管部门对大气污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_693667c12bda_6 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_693667c12bda_6 (e : Evidence) :
    review check_693667c12bda_6 e = .matched ↔ confirmed check_693667c12bda_6 e :=
  matched_iff check_693667c12bda_6 e
example : tests check_693667c12bda_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十三条（节选）　县级以上地方人民政府标准化行政主管部门对企业产品所执行的标准实行登记管理制度。
制度运行与推行核对
-/
def check_f50ca03f939c_23 : Rule :=
  ⟨"县级以上地方人民政府标准化行政主管部门对企业产品所执行的标准", .stated, "", .operate, none, "登记管理制度"⟩
theorem rule_f50ca03f939c_23 (e : Evidence) :
    review check_f50ca03f939c_23 e = .matched ↔ confirmed check_f50ca03f939c_23 e :=
  matched_iff check_f50ca03f939c_23 e
example : tests check_f50ca03f939c_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十六条（节选）　市容环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_788d88d6087e_16 : Rule :=
  ⟨"市容环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_788d88d6087e_16 (e : Evidence) :
    review check_788d88d6087e_16 e = .matched ↔ confirmed check_788d88d6087e_16 e :=
  matched_iff check_788d88d6087e_16 e
example : tests check_788d88d6087e_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十四条（节选）　自治区对生活垃圾、建筑垃圾实施分类管理。
制度运行与推行核对
-/
def check_788d88d6087e_34 : Rule :=
  ⟨"自治区对生活垃圾、建筑垃圾", .stated, "", .implement, none, "分类管理"⟩
theorem rule_788d88d6087e_34 (e : Evidence) :
    review check_788d88d6087e_34 e = .matched ↔ confirmed check_788d88d6087e_34 e :=
  matched_iff check_788d88d6087e_34 e
example : tests check_788d88d6087e_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第三十七条（节选）　自治区对水资源实行取水许可制度，
制度运行与推行核对
-/
def check_14ccc0c73646_37 : Rule :=
  ⟨"自治区对水资源", .stated, "", .operate, none, "取水许可制度"⟩
theorem rule_14ccc0c73646_37 (e : Evidence) :
    review check_14ccc0c73646_37 e = .matched ↔ confirmed check_14ccc0c73646_37 e :=
  matched_iff check_14ccc0c73646_37 e
example : tests check_14ccc0c73646_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十六条（节选）　技术合同实行认定登记制度。
制度运行与推行核对
-/
def check_3a00ab540ea8_16 : Rule :=
  ⟨"技术合同", .stated, "", .operate, none, "认定登记制度"⟩
theorem rule_3a00ab540ea8_16 (e : Evidence) :
    review check_3a00ab540ea8_16 e = .matched ↔ confirmed check_3a00ab540ea8_16 e :=
  matched_iff check_3a00ab540ea8_16 e
example : tests check_3a00ab540ea8_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十二条（节选）　法制宣传教育实行考试、考核制度。
制度运行与推行核对
-/
def check_e83f645c482c_22 : Rule :=
  ⟨"法制宣传教育", .stated, "", .operate, none, "考试、考核制度"⟩
theorem rule_e83f645c482c_22 (e : Evidence) :
    review check_e83f645c482c_22 e = .matched ↔ confirmed check_e83f645c482c_22 e :=
  matched_iff check_e83f645c482c_22 e
example : tests check_e83f645c482c_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十二条（节选）　法治宣传教育实行考试、考核制度。
制度运行与推行核对
-/
def check_66198c7e8493_22 : Rule :=
  ⟨"法治宣传教育", .stated, "", .operate, none, "考试、考核制度"⟩
theorem rule_66198c7e8493_22 (e : Evidence) :
    review check_66198c7e8493_22 e = .matched ↔ confirmed check_66198c7e8493_22 e :=
  matched_iff check_66198c7e8493_22 e
example : tests check_66198c7e8493_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第七条（节选）　统计部门、统计机构和统计人员实行统计工作责任制，
制度运行与推行核对
-/
def check_08ed4e88bc27_7 : Rule :=
  ⟨"统计部门、统计机构和统计人员", .stated, "", .operate, none, "统计工作责任制"⟩
theorem rule_08ed4e88bc27_7 (e : Evidence) :
    review check_08ed4e88bc27_7 e = .matched ↔ confirmed check_08ed4e88bc27_7 e :=
  matched_iff check_08ed4e88bc27_7 e
example : tests check_08ed4e88bc27_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十二条（节选）　自治区对机动车实行登记制度。
制度运行与推行核对
-/
def check_50e39f718b2e_12 : Rule :=
  ⟨"自治区对机动车", .stated, "", .operate, none, "登记制度"⟩
theorem rule_50e39f718b2e_12 (e : Evidence) :
    review check_50e39f718b2e_12 e = .matched ↔ confirmed check_50e39f718b2e_12 e :=
  matched_iff check_50e39f718b2e_12 e
example : tests check_50e39f718b2e_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
