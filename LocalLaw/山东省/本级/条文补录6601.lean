import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第二十八条（节选）　违反本条例规定，县（市、区）人民政府工作部门的派出机构及其工作人员未依法履行职责的，乡镇人民政府有权向设立该派出机构的部门或者监察机关提出意见建议，由有关部门或者监察机关依法予以调查处理。
机关承办候选逐项核对
-/
def check_4b1bbe0b176b_28 : Rule :=
  ⟨"违反本条例规定，县（市、区）人民政府工作部门的派出机构及其工作人员未依法履行职责的，乡镇人民政府有权向设立该派出机构的部门或者监察机关提出意见建议，", "有关部门", "监察机关", "依法予以调查处理"⟩
theorem rule_4b1bbe0b176b_28 (e : Evidence) :
    review check_4b1bbe0b176b_28 e = .found ↔ (e check_4b1bbe0b176b_28).applicable = .yes ∧
      (documented check_4b1bbe0b176b_28 e check_4b1bbe0b176b_28.first ∨ documented check_4b1bbe0b176b_28 e check_4b1bbe0b176b_28.second) :=
  found_iff check_4b1bbe0b176b_28 e
example : tests check_4b1bbe0b176b_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十五条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表资格依法终止的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止或者撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_54d1c01650ec_55 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表资格依法终止的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止或者撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_54d1c01650ec_55 (e : Evidence) :
    review check_54d1c01650ec_55 e = .found ↔ (e check_54d1c01650ec_55).applicable = .yes ∧
      (documented check_54d1c01650ec_55 e check_54d1c01650ec_55.first ∨ documented check_54d1c01650ec_55 e check_54d1c01650ec_55.second) :=
  found_iff check_54d1c01650ec_55 e
example : tests check_54d1c01650ec_55 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十五条（节选）　对在提供公共法律服务过程中存在违反职业道德或者执业纪律规范、牟取不正当利益、欺骗误导法律服务对象等行为的法律服务机构及其执业人员，记入公共法律服务诚信档案，由有关机关或者行业协会依照法律法规、团体章程规定给予处理并向社会公告。
机关承办候选逐项核对
-/
def check_ff516fa19743_45 : Rule :=
  ⟨"对在提供公共法律服务过程中存在违反职业道德或者执业纪律规范、牟取不正当利益、欺骗误导法律服务对象等行为的法律服务机构及其执业人员，记入公共法律服务诚信档案，", "有关机关", "行业协会", "依照法律法规、团体章程规定给予处理并向社会公告"⟩
theorem rule_ff516fa19743_45 (e : Evidence) :
    review check_ff516fa19743_45 e = .found ↔ (e check_ff516fa19743_45).applicable = .yes ∧
      (documented check_ff516fa19743_45 e check_ff516fa19743_45.first ∨ documented check_ff516fa19743_45 e check_ff516fa19743_45.second) :=
  found_iff check_ff516fa19743_45 e
example : tests check_ff516fa19743_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第二十条（节选）　对违反本条例的单位和公民，由其主管机关或者所在单位根据情节轻重，
机关承办候选逐项核对
-/
def check_259f87002f4f_20 : Rule :=
  ⟨"对违反本条例的单位和公民，", "其主管机关", "所在单位", "根据情节轻重"⟩
theorem rule_259f87002f4f_20 (e : Evidence) :
    review check_259f87002f4f_20 e = .found ↔ (e check_259f87002f4f_20).applicable = .yes ∧
      (documented check_259f87002f4f_20 e check_259f87002f4f_20.first ∨ documented check_259f87002f4f_20 e check_259f87002f4f_20.second) :=
  found_iff check_259f87002f4f_20 e
example : tests check_259f87002f4f_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十四条（节选）　产品质量技术监督部门在产品质量监督抽查中超过规定的数量索取样品或者向被检查人收取检验费用的，由上级产品质量技术监督部门或者监察机关责令退还；
机关承办候选逐项核对
-/
def check_cc2341f87d88_34 : Rule :=
  ⟨"产品质量技术监督部门在产品质量监督抽查中超过规定的数量索取样品或者向被检查人收取检验费用的，", "上级产品质量技术监督部门", "监察机关", "责令退还"⟩
theorem rule_cc2341f87d88_34 (e : Evidence) :
    review check_cc2341f87d88_34 e = .found ↔ (e check_cc2341f87d88_34).applicable = .yes ∧
      (documented check_cc2341f87d88_34 e check_cc2341f87d88_34.first ∨ documented check_cc2341f87d88_34 e check_cc2341f87d88_34.second) :=
  found_iff check_cc2341f87d88_34 e
example : tests check_cc2341f87d88_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十七条（节选）　应当以普通话为工作语言的人员不使用普通话的，由有关部门或者单位给予批评教育；
机关承办候选逐项核对
-/
def check_2bb3173de388_17 : Rule :=
  ⟨"应当以普通话为工作语言的人员不使用普通话的，", "有关部门", "单位", "给予批评教育"⟩
theorem rule_2bb3173de388_17 (e : Evidence) :
    review check_2bb3173de388_17 e = .found ↔ (e check_2bb3173de388_17).applicable = .yes ∧
      (documented check_2bb3173de388_17 e check_2bb3173de388_17.first ∨ documented check_2bb3173de388_17 e check_2bb3173de388_17.second) :=
  found_iff check_2bb3173de388_17 e
example : tests check_2bb3173de388_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十八条（节选）　违反本办法规定，城镇公共场所的设施、招牌和广告不使用规范汉字的，由县级以上人民政府语言文字工作部门或者有关行政部门责令改正；
机关承办候选逐项核对
-/
def check_2bb3173de388_18 : Rule :=
  ⟨"违反本办法规定，城镇公共场所的设施、招牌和广告不使用规范汉字的，", "县级以上人民政府语言文字工作部门", "有关行政部门", "责令改正"⟩
theorem rule_2bb3173de388_18 (e : Evidence) :
    review check_2bb3173de388_18 e = .found ↔ (e check_2bb3173de388_18).applicable = .yes ∧
      (documented check_2bb3173de388_18 e check_2bb3173de388_18.first ∨ documented check_2bb3173de388_18 e check_2bb3173de388_18.second) :=
  found_iff check_2bb3173de388_18 e
example : tests check_2bb3173de388_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十四条（节选）　违反本办法规定，批准减免耕地开垦费、土地复垦费、土地有偿使用费、征用土地费的，其批准行为无效，违法减免的各项费用由上级人民政府或者有关部门责令补缴。
机关承办候选逐项核对
-/
def check_feb9c044a4c4_54 : Rule :=
  ⟨"违反本办法规定，批准减免耕地开垦费、土地复垦费、土地有偿使用费、征用土地费的，其批准行为无效，违法减免的各项费用", "上级人民政府", "有关部门", "责令补缴"⟩
theorem rule_feb9c044a4c4_54 (e : Evidence) :
    review check_feb9c044a4c4_54 e = .found ↔ (e check_feb9c044a4c4_54).applicable = .yes ∧
      (documented check_feb9c044a4c4_54 e check_feb9c044a4c4_54.first ∨ documented check_feb9c044a4c4_54 e check_feb9c044a4c4_54.second) :=
  found_iff check_feb9c044a4c4_54 e
example : tests check_feb9c044a4c4_54 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十四条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织以及其他单位和个人，由县级以上人民政府或者有关部门按照有关规定予以表彰、奖励。
机关承办候选逐项核对
-/
def check_bc1e5508ad48_34 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织以及其他单位和个人，", "县级以上人民政府", "有关部门", "按照有关规定予以表彰、奖励"⟩
theorem rule_bc1e5508ad48_34 (e : Evidence) :
    review check_bc1e5508ad48_34 e = .found ↔ (e check_bc1e5508ad48_34).applicable = .yes ∧
      (documented check_bc1e5508ad48_34 e check_bc1e5508ad48_34.first ∨ documented check_bc1e5508ad48_34 e check_bc1e5508ad48_34.second) :=
  found_iff check_bc1e5508ad48_34 e
example : tests check_bc1e5508ad48_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第十七条（节选）　村务监督委员会和村民对村民委员会的答复不满意的，可以向乡镇人民政府或者县（市、区）人民政府及其有关部门反映，由有关人民政府或者主管部门依法处理。
机关承办候选逐项核对
-/
def check_73c4da83116c_17 : Rule :=
  ⟨"村务监督委员会和村民对村民委员会的答复不满意的，可以向乡镇人民政府或者县（市、区）人民政府及其有关部门反映，", "有关人民政府", "主管部门", "依法处理"⟩
theorem rule_73c4da83116c_17 (e : Evidence) :
    review check_73c4da83116c_17 e = .found ↔ (e check_73c4da83116c_17).applicable = .yes ∧
      (documented check_73c4da83116c_17 e check_73c4da83116c_17.first ∨ documented check_73c4da83116c_17 e check_73c4da83116c_17.second) :=
  found_iff check_73c4da83116c_17 e
example : tests check_73c4da83116c_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十六条（节选）　以科普为名非法收费或者摊派书籍、报刊、影视资料的，由各级人民政府或者有关主管部门给予批评教育、行政处分，
机关承办候选逐项核对
-/
def check_26cb8dfb4534_16 : Rule :=
  ⟨"以科普为名非法收费或者摊派书籍、报刊、影视资料的，", "各级人民政府", "有关主管部门", "给予批评教育、行政处分"⟩
theorem rule_26cb8dfb4534_16 (e : Evidence) :
    review check_26cb8dfb4534_16 e = .found ↔ (e check_26cb8dfb4534_16).applicable = .yes ∧
      (documented check_26cb8dfb4534_16 e check_26cb8dfb4534_16.first ∨ documented check_26cb8dfb4534_16 e check_26cb8dfb4534_16.second) :=
  found_iff check_26cb8dfb4534_16 e
example : tests check_26cb8dfb4534_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第四十四条（节选）　违反国务院《风景名胜区条例》和本条例规定的行为，由风景名胜区主管部门或者风景名胜区管理机构实施行政处罚。
机关承办候选逐项核对
-/
def check_9e65b85b63f3_44 : Rule :=
  ⟨"违反国务院《风景名胜区条例》和本条例规定的行为，", "风景名胜区主管部门", "风景名胜区管理机构", "实施行政处罚"⟩
theorem rule_9e65b85b63f3_44 (e : Evidence) :
    review check_9e65b85b63f3_44 e = .found ↔ (e check_9e65b85b63f3_44).applicable = .yes ∧
      (documented check_9e65b85b63f3_44 e check_9e65b85b63f3_44.first ∨ documented check_9e65b85b63f3_44 e check_9e65b85b63f3_44.second) :=
  found_iff check_9e65b85b63f3_44 e
example : tests check_9e65b85b63f3_44 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第五十一条（节选）　违反本条例，擅自以高新区名义从事活动的，由省人民政府或者省人民政府有关行政主管部门责令改正并依法予以处理。
机关承办候选逐项核对
-/
def check_320154dd1bad_51 : Rule :=
  ⟨"违反本条例，擅自以高新区名义从事活动的，", "省人民政府", "省人民政府有关行政主管部门", "责令改正并依法予以处理"⟩
theorem rule_320154dd1bad_51 (e : Evidence) :
    review check_320154dd1bad_51 e = .found ↔ (e check_320154dd1bad_51).applicable = .yes ∧
      (documented check_320154dd1bad_51 e check_320154dd1bad_51.first ∨ documented check_320154dd1bad_51 e check_320154dd1bad_51.second) :=
  found_iff check_320154dd1bad_51 e
example : tests check_320154dd1bad_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
