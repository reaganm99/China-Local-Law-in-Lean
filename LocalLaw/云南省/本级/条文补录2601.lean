import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第四十八条（节选）　从事中医诊疗服务的医疗机构从非法渠道购进中药饮片和药品、中医器械，或者使用掺杂掺假、染色增重、霉烂变质等中药饮片和药品的，由药监、卫生健康等部门责令改正，
责令事项核对
-/
def check_e0158d0e7f7b_48 : Rule := ⟨"从事中医诊疗服务的医疗机构从非法渠道购进中药饮片和药品、中医器械，或者使用掺杂掺假、染色增重、霉烂变质等中药饮片和药品的", "药监、卫生健康等部门", "", .unmarked, "改正"⟩
theorem rule_e0158d0e7f7b_48 (e : Evidence) :
    review check_e0158d0e7f7b_48 e = .matched ↔ matched check_e0158d0e7f7b_48 e :=
  matched_iff check_e0158d0e7f7b_48 e
example : tests check_e0158d0e7f7b_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十四条（节选）　违反本条例第二十三条第四、五、六项，第二十四条第二、四、五、六项的，由禄劝县、武定县人民政府承担云龙水库保护管理职责的机构责令改正；
责令事项核对
-/
def check_59a511bca632_34 : Rule := ⟨"违反本条例第二十三条第四、五、六项，第二十四条第二、四、五、六项的", "禄劝县、武定县人民政府承担云龙水库保护管理职责的机构", "", .unmarked, "改正"⟩
theorem rule_59a511bca632_34 (e : Evidence) :
    review check_59a511bca632_34 e = .matched ↔ matched check_59a511bca632_34 e :=
  matched_iff check_59a511bca632_34 e
example : tests check_59a511bca632_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二十三条（节选）　违反本条例第十五条第一款规定，随意改变土地用途的，由土地行政主管部门责令限期改正；
限期指令核对
-/
def check_f94b97ff836f_23 : Rule := ⟨"违反本条例第十五条第一款规定，随意改变土地用途的", "土地行政主管部门", "", .deadline, "改正"⟩
theorem rule_f94b97ff836f_23 (e : Evidence) :
    review check_f94b97ff836f_23 e = .matched ↔ matched check_f94b97ff836f_23 e :=
  matched_iff check_f94b97ff836f_23 e
example : tests check_f94b97ff836f_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二十四条（节选）　违反本条例第十七条规定的，由体育行政主管部门责令限期改正；
限期指令核对
-/
def check_f94b97ff836f_24 : Rule := ⟨"违反本条例第十七条规定的", "体育行政主管部门", "", .deadline, "改正"⟩
theorem rule_f94b97ff836f_24 (e : Evidence) :
    review check_f94b97ff836f_24 e = .matched ↔ matched check_f94b97ff836f_24 e :=
  matched_iff check_f94b97ff836f_24 e
example : tests check_f94b97ff836f_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十七条（节选）　违反本条例第十二条规定的，由县级人民政府农业机械管理部门责令纠正，
责令事项核对
-/
def check_98bcad48424e_27 : Rule := ⟨"违反本条例第十二条规定的", "县级人民政府农业机械管理部门", "", .unmarked, "纠正"⟩
theorem rule_98bcad48424e_27 (e : Evidence) :
    review check_98bcad48424e_27 e = .matched ↔ matched check_98bcad48424e_27 e :=
  matched_iff check_98bcad48424e_27 e
example : tests check_98bcad48424e_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五十条（节选）　医疗机构违反本条例第二十七条第一款规定的，由县级以上卫生行政部门责令限期改正；
限期指令核对
-/
def check_eb51bd8a8dac_50 : Rule := ⟨"医疗机构违反本条例第二十七条第一款规定的", "县级以上卫生行政部门", "", .deadline, "改正"⟩
theorem rule_eb51bd8a8dac_50 (e : Evidence) :
    review check_eb51bd8a8dac_50 e = .matched ↔ matched check_eb51bd8a8dac_50 e :=
  matched_iff check_eb51bd8a8dac_50 e
example : tests check_eb51bd8a8dac_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十六条（节选）　伪造、涂改、转让、出借、出租资质证书、商品房预售许可证书的，由县级以上住房城乡建设行政主管部门责令限期改正，
限期指令核对
-/
def check_0b2ce50a859b_36 : Rule := ⟨"伪造、涂改、转让、出借、出租资质证书、商品房预售许可证书的", "县级以上住房城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_0b2ce50a859b_36 (e : Evidence) :
    review check_0b2ce50a859b_36 e = .matched ↔ matched check_0b2ce50a859b_36 e :=
  matched_iff check_0b2ce50a859b_36 e
example : tests check_0b2ce50a859b_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十七条（节选）　违反本条例规定，未办理资质年检或者年检不合格的，由县级以上住房城乡建设行政主管部门责令限期改正；
限期指令核对
-/
def check_0b2ce50a859b_37 : Rule := ⟨"违反本条例规定，未办理资质年检或者年检不合格的", "县级以上住房城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_0b2ce50a859b_37 (e : Evidence) :
    review check_0b2ce50a859b_37 e = .matched ↔ matched check_0b2ce50a859b_37 e :=
  matched_iff check_0b2ce50a859b_37 e
example : tests check_0b2ce50a859b_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第三十五条（节选）　州（市）、县级人民政府使用失业保险基金平衡财政预算的，由上一级人民政府责令改正，
责令事项核对
-/
def check_5613db692789_35 : Rule := ⟨"州（市）、县级人民政府使用失业保险基金平衡财政预算的", "上一级人民政府", "", .unmarked, "改正"⟩
theorem rule_5613db692789_35 (e : Evidence) :
    review check_5613db692789_35 e = .matched ↔ matched check_5613db692789_35 e :=
  matched_iff check_5613db692789_35 e
example : tests check_5613db692789_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十四条（节选）　师范毕业生不从事教育教学工作或者未完成服务期限的，由教育行政部门责令改正；
责令事项核对
-/
def check_de55a09ceed6_24 : Rule := ⟨"师范毕业生不从事教育教学工作或者未完成服务期限的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_de55a09ceed6_24 (e : Evidence) :
    review check_de55a09ceed6_24 e = .matched ↔ matched check_de55a09ceed6_24 e :=
  matched_iff check_de55a09ceed6_24 e
example : tests check_de55a09ceed6_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十五条（节选）　如有违反的，由乡级人民政府责令改正。
责令事项核对
-/
def check_338b9f9fd12f_35 : Rule := ⟨"如有违反的", "乡级人民政府", "", .unmarked, "改正"⟩
theorem rule_338b9f9fd12f_35 (e : Evidence) :
    review check_338b9f9fd12f_35 e = .matched ↔ matched check_338b9f9fd12f_35 e :=
  matched_iff check_338b9f9fd12f_35 e
example : tests check_338b9f9fd12f_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十一条（节选）　用人单位违反本条例规定，对依法履行职责的工会劳动法律监督委员会委员和监督员，通过调动工作岗位、扣减工资福利、解除劳动合同等方式进行报复的，由人力资源社会保障行政部门责令改正；
责令事项核对
-/
def check_b1b055269ebd_31 : Rule := ⟨"用人单位违反本条例规定，对依法履行职责的工会劳动法律监督委员会委员和监督员，通过调动工作岗位、扣减工资福利、解除劳动合同等方式进行报复的", "人力资源社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_b1b055269ebd_31 (e : Evidence) :
    review check_b1b055269ebd_31 e = .matched ↔ matched check_b1b055269ebd_31 e :=
  matched_iff check_b1b055269ebd_31 e
example : tests check_b1b055269ebd_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十一条（节选）　违反本条例第十五条规定，建设单位擅自扩大建设规模、增加建设内容、提高建设标准的，由原审批部门责令改正，
责令事项核对
-/
def check_1822cd00a144_21 : Rule := ⟨"违反本条例第十五条规定，建设单位擅自扩大建设规模、增加建设内容、提高建设标准的", "原审批部门", "", .unmarked, "改正"⟩
theorem rule_1822cd00a144_21 (e : Evidence) :
    review check_1822cd00a144_21 e = .matched ↔ matched check_1822cd00a144_21 e :=
  matched_iff check_1822cd00a144_21 e
example : tests check_1822cd00a144_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十八条（节选）　违反本条例第八条、第十条规定，使用袋装水泥的，由散装水泥行政主管部门责令改正，
责令事项核对
-/
def check_8d5c6e2b6953_28 : Rule := ⟨"违反本条例第八条、第十条规定，使用袋装水泥的", "散装水泥行政主管部门", "", .unmarked, "改正"⟩
theorem rule_8d5c6e2b6953_28 (e : Evidence) :
    review check_8d5c6e2b6953_28 e = .matched ↔ matched check_8d5c6e2b6953_28 e :=
  matched_iff check_8d5c6e2b6953_28 e
example : tests check_8d5c6e2b6953_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十九条（节选）　违反本条例第九条规定，现场搅拌混凝土、砂浆的，由散装水泥行政主管部门责令改正，
责令事项核对
-/
def check_8d5c6e2b6953_29 : Rule := ⟨"违反本条例第九条规定，现场搅拌混凝土、砂浆的", "散装水泥行政主管部门", "", .unmarked, "改正"⟩
theorem rule_8d5c6e2b6953_29 (e : Evidence) :
    review check_8d5c6e2b6953_29 e = .matched ↔ matched check_8d5c6e2b6953_29 e :=
  matched_iff check_8d5c6e2b6953_29 e
example : tests check_8d5c6e2b6953_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第五十七条（节选）　旅游车辆驾驶员违反本条例第三十八条规定的，由旅游行政主管部门责令改正；
责令事项核对
-/
def check_2b4b74dd4243_57 : Rule := ⟨"旅游车辆驾驶员违反本条例第三十八条规定的", "旅游行政主管部门", "", .unmarked, "改正"⟩
theorem rule_2b4b74dd4243_57 (e : Evidence) :
    review check_2b4b74dd4243_57 e = .matched ↔ matched check_2b4b74dd4243_57 e :=
  matched_iff check_2b4b74dd4243_57 e
example : tests check_2b4b74dd4243_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四十三条（节选）　违反本条例第三十二条第三款规定的，由省林业行政主管部门责令限期改正，
限期指令核对
-/
def check_92400f06f3dc_43 : Rule := ⟨"违反本条例第三十二条第三款规定的", "省林业行政主管部门", "", .deadline, "改正"⟩
theorem rule_92400f06f3dc_43 (e : Evidence) :
    review check_92400f06f3dc_43 e = .matched ↔ matched check_92400f06f3dc_43 e :=
  matched_iff check_92400f06f3dc_43 e
example : tests check_92400f06f3dc_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十六条（节选）　违反本条例第四条、第八条、第十九条规定的，由上级人民政府责令限期改正；
限期指令核对
-/
def check_4491ad461c80_26 : Rule := ⟨"违反本条例第四条、第八条、第十九条规定的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_4491ad461c80_26 (e : Evidence) :
    review check_4491ad461c80_26 e = .matched ↔ matched check_4491ad461c80_26 e :=
  matched_iff check_4491ad461c80_26 e
example : tests check_4491ad461c80_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三十二条（节选）　违反本条例第二十四条规定的，由县级以上人民政府价格行政管理部门责令改正；
责令事项核对
-/
def check_4491ad461c80_32 : Rule := ⟨"违反本条例第二十四条规定的", "县级以上人民政府价格行政管理部门", "", .unmarked, "改正"⟩
theorem rule_4491ad461c80_32 (e : Evidence) :
    review check_4491ad461c80_32 e = .matched ↔ matched check_4491ad461c80_32 e :=
  matched_iff check_4491ad461c80_32 e
example : tests check_4491ad461c80_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第二十二条（节选）　违反本条例第十九条第二款、第三款规定的，由县级以上工业经济行政主管部门责令改正，
责令事项核对
-/
def check_a63e96a1814e_22 : Rule := ⟨"违反本条例第十九条第二款、第三款规定的", "县级以上工业经济行政主管部门", "", .unmarked, "改正"⟩
theorem rule_a63e96a1814e_22 (e : Evidence) :
    review check_a63e96a1814e_22 e = .matched ↔ matched check_a63e96a1814e_22 e :=
  matched_iff check_a63e96a1814e_22 e
example : tests check_a63e96a1814e_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第四十四条（节选）　非法占用公布的养殖水域、滩涂或者擅自改变用途的，由县级以上人民政府责令限期恢复原状；
限期指令核对
-/
def check_2d2efe5c1d31_44 : Rule := ⟨"非法占用公布的养殖水域、滩涂或者擅自改变用途的", "县级以上人民政府", "", .deadline, "恢复原状"⟩
theorem rule_2d2efe5c1d31_44 (e : Evidence) :
    review check_2d2efe5c1d31_44 e = .matched ↔ matched check_2d2efe5c1d31_44 e :=
  matched_iff check_2d2efe5c1d31_44 e
example : tests check_2d2efe5c1d31_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第二十一条（节选）　重点用能单位拒绝能源检测机构依法进行检测的，由县级以上人民政府节能行政主管部门责令限期改正，
限期指令核对
-/
def check_cd5dce7ffe4d_21 : Rule := ⟨"重点用能单位拒绝能源检测机构依法进行检测的", "县级以上人民政府节能行政主管部门", "", .deadline, "改正"⟩
theorem rule_cd5dce7ffe4d_21 (e : Evidence) :
    review check_cd5dce7ffe4d_21 e = .matched ↔ matched check_cd5dce7ffe4d_21 e :=
  matched_iff check_cd5dce7ffe4d_21 e
example : tests check_cd5dce7ffe4d_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第四十九条（节选）　客运经营从业人员以转让客运车辆或者客运班线承包合同为名，倒卖客运线路经营权的，由县级以上道路运输管理机构责令限期改正，
限期指令核对
-/
def check_6110da471c08_49 : Rule := ⟨"客运经营从业人员以转让客运车辆或者客运班线承包合同为名，倒卖客运线路经营权的", "县级以上道路运输管理机构", "", .deadline, "改正"⟩
theorem rule_6110da471c08_49 (e : Evidence) :
    review check_6110da471c08_49 e = .matched ↔ matched check_6110da471c08_49 e :=
  matched_iff check_6110da471c08_49 e
example : tests check_6110da471c08_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十四条（节选）　建设单位违反本条例规定，未按照标准和规范设置信报箱的，由邮政管理机构责令限期改正；
限期指令核对
-/
def check_5332dcce0624_44 : Rule := ⟨"建设单位违反本条例规定，未按照标准和规范设置信报箱的", "邮政管理机构", "", .deadline, "改正"⟩
theorem rule_5332dcce0624_44 (e : Evidence) :
    review check_5332dcce0624_44 e = .matched ↔ matched check_5332dcce0624_44 e :=
  matched_iff check_5332dcce0624_44 e
example : tests check_5332dcce0624_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第四十九条（节选）　违反本条例规定，单位或者个人擅自出售风景名胜区门票的，由风景名胜区管理机构责令改正；
责令事项核对
-/
def check_4527826d65d0_49 : Rule := ⟨"违反本条例规定，单位或者个人擅自出售风景名胜区门票的", "风景名胜区管理机构", "", .unmarked, "改正"⟩
theorem rule_4527826d65d0_49 (e : Evidence) :
    review check_4527826d65d0_49 e = .matched ↔ matched check_4527826d65d0_49 e :=
  matched_iff check_4527826d65d0_49 e
example : tests check_4527826d65d0_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
