import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第五十条（节选）　违反本条例第三十三条第二款规定，项目实施单位及其工作人员擅自变更农村扶贫项目的，由县级人民政府扶贫项目行业主管部门责令改正；
责令事项核对
-/
def check_d2f1038df957_50 : Rule := ⟨"违反本条例第三十三条第二款规定，项目实施单位及其工作人员擅自变更农村扶贫项目的", "县级人民政府扶贫项目行业主管部门", "", .unmarked, "改正"⟩
theorem rule_d2f1038df957_50 (e : Evidence) :
    review check_d2f1038df957_50 e = .matched ↔ matched check_d2f1038df957_50 e :=
  matched_iff check_d2f1038df957_50 e
example : tests check_d2f1038df957_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第五十一条（节选）　违反本条例第三十六条第二款规定，非法占用、变卖或者毁坏农村扶贫开发项目形成的设施、设备等资产的，由有关部门责令限期改正，
限期指令核对
-/
def check_d2f1038df957_51 : Rule := ⟨"违反本条例第三十六条第二款规定，非法占用、变卖或者毁坏农村扶贫开发项目形成的设施、设备等资产的", "有关部门", "", .deadline, "改正"⟩
theorem rule_d2f1038df957_51 (e : Evidence) :
    review check_d2f1038df957_51 e = .matched ↔ matched check_d2f1038df957_51 e :=
  matched_iff check_d2f1038df957_51 e
example : tests check_d2f1038df957_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三十三条（节选）　各级人民政府、县级以上人民政府有关部门非法干预农村集体经济组织经营管理和财产管理活动或者未依法履行相应监管职责的，由上级人民政府责令限期改正；
限期指令核对
-/
def check_2af2d57af4c8_33 : Rule := ⟨"各级人民政府、县级以上人民政府有关部门非法干预农村集体经济组织经营管理和财产管理活动或者未依法履行相应监管职责的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_2af2d57af4c8_33 (e : Evidence) :
    review check_2af2d57af4c8_33 e = .matched ↔ matched check_2af2d57af4c8_33 e :=
  matched_iff check_2af2d57af4c8_33 e
example : tests check_2af2d57af4c8_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十七条（节选）　违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的，由县级以上人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_6576b4bf35c6_27 : Rule := ⟨"违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的", "县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_6576b4bf35c6_27 (e : Evidence) :
    review check_6576b4bf35c6_27 e = .matched ↔ matched check_6576b4bf35c6_27 e :=
  matched_iff check_6576b4bf35c6_27 e
example : tests check_6576b4bf35c6_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十九条（节选）　违反本条例规定，设有食堂的单位未制定或者未实施防止食品浪费措施的，由县级以上人民政府有关部门责令改正，
责令事项核对
-/
def check_6576b4bf35c6_29 : Rule := ⟨"违反本条例规定，设有食堂的单位未制定或者未实施防止食品浪费措施的", "县级以上人民政府有关部门", "", .unmarked, "改正"⟩
theorem rule_6576b4bf35c6_29 (e : Evidence) :
    review check_6576b4bf35c6_29 e = .matched ↔ matched check_6576b4bf35c6_29 e :=
  matched_iff check_6576b4bf35c6_29 e
example : tests check_6576b4bf35c6_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十三条（节选）　违反本条例第七条第一款、第八条规定的，由工商行政管理部门责令限期改正；
限期指令核对
-/
def check_997b5354c23e_23 : Rule := ⟨"违反本条例第七条第一款、第八条规定的", "工商行政管理部门", "", .deadline, "改正"⟩
theorem rule_997b5354c23e_23 (e : Evidence) :
    review check_997b5354c23e_23 e = .matched ↔ matched check_997b5354c23e_23 e :=
  matched_iff check_997b5354c23e_23 e
example : tests check_997b5354c23e_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三十条（节选）　违反本条例规定，房地产开发企业将未组织竣工验收、验收不合格的商品房擅自交付使用的或者对不合格建设工程按照合格验收的，由县级以上人民政府住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_bd49e22160c2_30 : Rule := ⟨"违反本条例规定，房地产开发企业将未组织竣工验收、验收不合格的商品房擅自交付使用的或者对不合格建设工程按照合格验收的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_bd49e22160c2_30 (e : Evidence) :
    review check_bd49e22160c2_30 e = .matched ↔ matched check_bd49e22160c2_30 e :=
  matched_iff check_bd49e22160c2_30 e
example : tests check_bd49e22160c2_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三十一条（节选）　违反本条例规定，房地产开发企业擅自预售商品房的，由县级以上人民政府房地产主管部门责令停止违法行为，
责令事项核对
-/
def check_bd49e22160c2_31 : Rule := ⟨"违反本条例规定，房地产开发企业擅自预售商品房的", "县级以上人民政府房地产主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_bd49e22160c2_31 (e : Evidence) :
    review check_bd49e22160c2_31 e = .matched ↔ matched check_bd49e22160c2_31 e :=
  matched_iff check_bd49e22160c2_31 e
example : tests check_bd49e22160c2_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十三条（节选）　违反本条例规定，经审批的宗教活动场所在建设过程中随意更改建设规划、扩大建设规模的，由相关部门责令停止施工，
责令事项核对
-/
def check_4bc68c1b298e_83 : Rule := ⟨"违反本条例规定，经审批的宗教活动场所在建设过程中随意更改建设规划、扩大建设规模的", "相关部门", "", .unmarked, "停止施工"⟩
theorem rule_4bc68c1b298e_83 (e : Evidence) :
    review check_4bc68c1b298e_83 e = .matched ↔ matched check_4bc68c1b298e_83 e :=
  matched_iff check_4bc68c1b298e_83 e
example : tests check_4bc68c1b298e_83 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十四条（节选）　临时活动地点的活动违反本条例相关规定的，由宗教事务部门责令改正；
责令事项核对
-/
def check_4bc68c1b298e_84 : Rule := ⟨"临时活动地点的活动违反本条例相关规定的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_4bc68c1b298e_84 (e : Evidence) :
    review check_4bc68c1b298e_84 e = .matched ↔ matched check_4bc68c1b298e_84 e :=
  matched_iff check_4bc68c1b298e_84 e
example : tests check_4bc68c1b298e_84 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第四十六条（节选）　未在规定时间内移交印章、办公场所、集体资产、财务账册、工作档案以及其他相关资料或者资产的，由街道办事处责令改正，
责令事项核对
-/
def check_844369fb9bf6_46 : Rule := ⟨"未在规定时间内移交印章、办公场所、集体资产、财务账册、工作档案以及其他相关资料或者资产的", "街道办事处", "", .unmarked, "改正"⟩
theorem rule_844369fb9bf6_46 (e : Evidence) :
    review check_844369fb9bf6_46 e = .matched ↔ matched check_844369fb9bf6_46 e :=
  matched_iff check_844369fb9bf6_46 e
example : tests check_844369fb9bf6_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十七条（节选）　违反本条例规定，使用农膜的企业、农民专业合作社等农业生产经营组织未建立规范使用台账的，由县级以上人民政府农业农村主管部门责令限期改正。
限期指令核对
-/
def check_ca489e241d4b_17 : Rule := ⟨"违反本条例规定，使用农膜的企业、农民专业合作社等农业生产经营组织未建立规范使用台账的", "县级以上人民政府农业农村主管部门", "", .deadline, "改正"⟩
theorem rule_ca489e241d4b_17 (e : Evidence) :
    review check_ca489e241d4b_17 e = .matched ↔ matched check_ca489e241d4b_17 e :=
  matched_iff check_ca489e241d4b_17 e
example : tests check_ca489e241d4b_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第四十六条（节选）　未在规定时间内移交印章、办公场所、办公用具、集体财务账册、固定资产、债权债务、工作档案以及其他相关资料或者资产的，由乡镇人民政府责令改正，
责令事项核对
-/
def check_6171613955d9_46 : Rule := ⟨"未在规定时间内移交印章、办公场所、办公用具、集体财务账册、固定资产、债权债务、工作档案以及其他相关资料或者资产的", "乡镇人民政府", "", .unmarked, "改正"⟩
theorem rule_6171613955d9_46 (e : Evidence) :
    review check_6171613955d9_46 e = .matched ↔ matched check_6171613955d9_46 e :=
  matched_iff check_6171613955d9_46 e
example : tests check_6171613955d9_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第四十二条（节选）　市（州）地方标准的制定事项范围或者制定主体不符合法律、行政法规和国家有关规定的，由省人民政府标准化行政主管部门责令限期改正；
限期指令核对
-/
def check_b3cc62ac21d0_42 : Rule := ⟨"市（州）地方标准的制定事项范围或者制定主体不符合法律、行政法规和国家有关规定的", "省人民政府标准化行政主管部门", "", .deadline, "改正"⟩
theorem rule_b3cc62ac21d0_42 (e : Evidence) :
    review check_b3cc62ac21d0_42 e = .matched ↔ matched check_b3cc62ac21d0_42 e :=
  matched_iff check_b3cc62ac21d0_42 e
example : tests check_b3cc62ac21d0_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三十八条（节选）　作为统计调查对象的个人在重大国情国力普查活动中拒绝、阻碍统计调查，或者提供不真实或者不完整的普查资料的，由县级以上人民政府统计机构责令改正，
责令事项核对
-/
def check_2072d20e77dd_38 : Rule := ⟨"作为统计调查对象的个人在重大国情国力普查活动中拒绝、阻碍统计调查，或者提供不真实或者不完整的普查资料的", "县级以上人民政府统计机构", "", .unmarked, "改正"⟩
theorem rule_2072d20e77dd_38 (e : Evidence) :
    review check_2072d20e77dd_38 e = .matched ↔ matched check_2072d20e77dd_38 e :=
  matched_iff check_2072d20e77dd_38 e
example : tests check_2072d20e77dd_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十条（节选）　建设单位未按照国家规定的标准设置信报箱的，由邮政管理部门责令限期改正；
限期指令核对
-/
def check_8bdce6e75612_10 : Rule := ⟨"建设单位未按照国家规定的标准设置信报箱的", "邮政管理部门", "", .deadline, "改正"⟩
theorem rule_8bdce6e75612_10 (e : Evidence) :
    review check_8bdce6e75612_10 e = .matched ↔ matched check_8bdce6e75612_10 e :=
  matched_iff check_8bdce6e75612_10 e
example : tests check_8bdce6e75612_10 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
