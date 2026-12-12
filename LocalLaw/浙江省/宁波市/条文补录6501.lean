import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第十一条（节选）　对代表提出的属于政府职能范围的综合性强、涉及面广、办理难度大或代表多年反复提出、问题反映比较集中的建议、批评和意见，由市人民政府办公厅牵头办理。
明示承办与办理环节
-/
def check_254a9fbecb2d_11 : Rule :=
  ⟨"对代表提出的属于政府职能范围的综合性强、涉及面广、办理难度大或代表多年反复提出、问题反映比较集中的建议、批评和意见，", false, .office, "市人民政府办公厅", .operation, "牵头办理"⟩
theorem rule_254a9fbecb2d_11 (e : Evidence) :
    review check_254a9fbecb2d_11 e = .matched ↔ confirmed check_254a9fbecb2d_11 e :=
  matched_iff check_254a9fbecb2d_11 e
example : tests check_254a9fbecb2d_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三十三条（节选）　各级人民政府、司法行政机关、基层人民法院、其他国家机关及其工作人员未履行或者怠于履行本条例规定的，由有权机关责令改正，
明示承办与办理环节
-/
def check_059b6c9e0ed7_33 : Rule :=
  ⟨"各级人民政府、司法行政机关、基层人民法院、其他国家机关及其工作人员未履行或者怠于履行本条例规定的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_059b6c9e0ed7_33 (e : Evidence) :
    review check_059b6c9e0ed7_33 e = .matched ↔ confirmed check_059b6c9e0ed7_33 e :=
  matched_iff check_059b6c9e0ed7_33 e
example : tests check_059b6c9e0ed7_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第十五条（节选）　其中镇海区和北仑区范围内的，由区人民政府提出申请，
明示承办与办理环节
-/
def check_3235b669d0ec_15 : Rule :=
  ⟨"其中镇海区和北仑区范围内的，", false, .government, "区人民政府", .drafting, "提出申请"⟩
theorem rule_3235b669d0ec_15 (e : Evidence) :
    review check_3235b669d0ec_15 e = .matched ↔ confirmed check_3235b669d0ec_15 e :=
  matched_iff check_3235b669d0ec_15 e
example : tests check_3235b669d0ec_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六十五条（节选）　违反本条例规定，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证确定的内容进行建设的，由自然资源和规划主管部门责令停止建设，
明示承办与办理环节
-/
def check_b3a1bd18e58b_65 : Rule :=
  ⟨"违反本条例规定，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证确定的内容进行建设的，", false, .department, "自然资源和规划主管部门", .order, "责令停止建设"⟩
theorem rule_b3a1bd18e58b_65 (e : Evidence) :
    review check_b3a1bd18e58b_65 e = .matched ↔ confirmed check_b3a1bd18e58b_65 e :=
  matched_iff check_b3a1bd18e58b_65 e
example : tests check_b3a1bd18e58b_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第五十四条（节选）　违反本条例第二十六条规定，未在房屋装修前进行备案的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令限期备案；
明示承办与办理环节
-/
def check_2106932b6914_54 : Rule :=
  ⟨"违反本条例第二十六条规定，未在房屋装修前进行备案的，", false, .department, "房屋所在地县（市）区住房和城乡建设行政主管部门", .order, "责令限期备案"⟩
theorem rule_2106932b6914_54 (e : Evidence) :
    review check_2106932b6914_54 e = .matched ↔ confirmed check_2106932b6914_54 e :=
  matched_iff check_2106932b6914_54 e
example : tests check_2106932b6914_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第五条（节选）　根据本条例设立工会劳动保障法律监督委员会的，由工会劳动保障法律监督委员会具体实施劳动保障法律监督工作。
明示承办与办理环节
-/
def check_832f856add25_5 : Rule :=
  ⟨"根据本条例设立工会劳动保障法律监督委员会的，", false, .committee, "工会劳动保障法律监督委员会", .operation, "具体实施劳动保障法律监督工作"⟩
theorem rule_832f856add25_5 (e : Evidence) :
    review check_832f856add25_5 e = .matched ↔ confirmed check_832f856add25_5 e :=
  matched_iff check_832f856add25_5 e
example : tests check_832f856add25_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十七条（节选）　违反本条例第十四条规定对工会劳动保障法律监督员调动工作岗位或解除劳动合同的，由劳动保障行政部门责令改正、恢复工作；
明示承办与办理环节
-/
def check_832f856add25_27 : Rule :=
  ⟨"违反本条例第十四条规定对工会劳动保障法律监督员调动工作岗位或解除劳动合同的，", false, .department, "劳动保障行政部门", .order, "责令改正、恢复工作"⟩
theorem rule_832f856add25_27 (e : Evidence) :
    review check_832f856add25_27 e = .matched ↔ confirmed check_832f856add25_27 e :=
  matched_iff check_832f856add25_27 e
example : tests check_832f856add25_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三十六条（节选）　违反本条例规定的慈城古县城容貌标准，安装和设置户外设施影响古县城风貌的，由慈城古县城保护管理机构责令限期改正或者拆除，
明示承办与办理环节
-/
def check_8d7238f19493_36 : Rule :=
  ⟨"违反本条例规定的慈城古县城容貌标准，安装和设置户外设施影响古县城风貌的，", false, .agency, "慈城古县城保护管理机构", .order, "责令限期改正或者拆除"⟩
theorem rule_8d7238f19493_36 (e : Evidence) :
    review check_8d7238f19493_36 e = .matched ↔ confirmed check_8d7238f19493_36 e :=
  matched_iff check_8d7238f19493_36 e
example : tests check_8d7238f19493_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十六条（节选）　单位保存的档案，由该单位公布，
明示承办与办理环节
-/
def check_3cae32e0732e_36 : Rule :=
  ⟨"单位保存的档案，", false, .unit, "该单位", .publication, "公布"⟩
theorem rule_3cae32e0732e_36 (e : Evidence) :
    review check_3cae32e0732e_36 e = .matched ↔ confirmed check_3cae32e0732e_36 e :=
  matched_iff check_3cae32e0732e_36 e
example : tests check_3cae32e0732e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第二条（节选）　本条例所称的爱国卫生工作，是指由政府组织领导、动员全民参与，
明示承办与办理环节
-/
def check_6189c2d16e07_2 : Rule :=
  ⟨"本条例所称的爱国卫生工作，是指", false, .government, "政府", .operation, "组织领导、动员全民参与"⟩
theorem rule_6189c2d16e07_2 (e : Evidence) :
    review check_6189c2d16e07_2 e = .matched ↔ confirmed check_6189c2d16e07_2 e :=
  matched_iff check_6189c2d16e07_2 e
example : tests check_6189c2d16e07_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第五十九条（节选）　过渡期的区域和期限由市人民政府规定。
明示承办与办理环节
-/
def check_1532cc55f251_59 : Rule :=
  ⟨"过渡期的区域和期限", false, .government, "市人民政府", .decision, "规定"⟩
theorem rule_1532cc55f251_59 (e : Evidence) :
    review check_1532cc55f251_59 e = .matched ↔ confirmed check_1532cc55f251_59 e :=
  matched_iff check_1532cc55f251_59 e
example : tests check_1532cc55f251_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二十五条（节选）　职业院校、企业违反本条例规定，骗取、套取校企合作专项资金和相关政策优惠的，由相关行政部门责令限期退还，
明示承办与办理环节
-/
def check_e16403980e23_25 : Rule :=
  ⟨"职业院校、企业违反本条例规定，骗取、套取校企合作专项资金和相关政策优惠的，", false, .department, "相关行政部门", .order, "责令限期退还"⟩
theorem rule_e16403980e23_25 (e : Evidence) :
    review check_e16403980e23_25 e = .matched ↔ confirmed check_e16403980e23_25 e :=
  matched_iff check_e16403980e23_25 e
example : tests check_e16403980e23_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十九条（节选）　本条例规定的行政处罚，依法实行综合行政执法的，由综合行政执法部门依法实施。
明示承办与办理环节
-/
def check_e4bc445c2a98_29 : Rule :=
  ⟨"本条例规定的行政处罚，依法实行综合行政执法的，", false, .department, "综合行政执法部门", .operation, "依法实施"⟩
theorem rule_e4bc445c2a98_29 (e : Evidence) :
    review check_e4bc445c2a98_29 e = .matched ↔ confirmed check_e4bc445c2a98_29 e :=
  matched_iff check_e4bc445c2a98_29 e
example : tests check_e4bc445c2a98_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第二十条（节选）　违反本条例第四条、第十五条规定，接受单位改变遗体用途或进行有偿利用遗体活动的，由市卫生行政部门取消其开展遗体捐献接受工作的资格，
明示承办与办理环节
-/
def check_9b3b24247644_20 : Rule :=
  ⟨"违反本条例第四条、第十五条规定，接受单位改变遗体用途或进行有偿利用遗体活动的，", false, .department, "市卫生行政部门", .response, "取消其开展遗体捐献接受工作的资格"⟩
theorem rule_9b3b24247644_20 (e : Evidence) :
    review check_9b3b24247644_20 e = .matched ↔ confirmed check_9b3b24247644_20 e :=
  matched_iff check_9b3b24247644_20 e
example : tests check_9b3b24247644_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十条（节选）　规划治导线确定的防洪工程规划保留区和控制范围由水行政主管部门予以公告。
明示承办与办理环节
-/
def check_80df588a594a_10 : Rule :=
  ⟨"规划治导线确定的防洪工程规划保留区和控制范围", false, .department, "水行政主管部门", .publication, "予以公告"⟩
theorem rule_80df588a594a_10 (e : Evidence) :
    review check_80df588a594a_10 e = .matched ↔ confirmed check_80df588a594a_10 e :=
  matched_iff check_80df588a594a_10 e
example : tests check_80df588a594a_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第三十条（节选）　经法定程序，本市对非机动车违法行为实行综合行政执法的，相关行政执法职责由综合行政执法部门承担。
明示承办与办理环节
-/
def check_019cb12078a6_30 : Rule :=
  ⟨"经法定程序，本市对非机动车违法行为实行综合行政执法的，相关行政执法职责", false, .department, "综合行政执法部门", .operation, "承担"⟩
theorem rule_019cb12078a6_30 (e : Evidence) :
    review check_019cb12078a6_30 e = .matched ↔ confirmed check_019cb12078a6_30 e :=
  matched_iff check_019cb12078a6_30 e
example : tests check_019cb12078a6_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
