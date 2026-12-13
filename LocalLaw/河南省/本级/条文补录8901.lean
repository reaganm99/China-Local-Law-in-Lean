import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十六条（节选）　事业单位违反本条例第十二条规定，由主管部门责令改正；
责令改正事项核对
-/
def check_c5bf98457382_26 : Rule :=
  ⟨"事业单位违反本条例第十二条规定", "主管部门", "改正", .unspecified⟩
theorem rule_c5bf98457382_26 (e : Evidence) :
    review check_c5bf98457382_26 e = .matched ↔ confirmed check_c5bf98457382_26 e :=
  matched_iff check_c5bf98457382_26 e
example : tests check_c5bf98457382_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十六条（节选）　违反本条例规定，解除依法行使职权的职工、职工代表、职工董事、职工监事和工会工作人员劳动合同的，由县级以上人民政府劳动和社会保障部门责令改正；
责令改正事项核对
-/
def check_f0fc8ef0cdff_36 : Rule :=
  ⟨"违反本条例规定，解除依法行使职权的职工、职工代表、职工董事、职工监事和工会工作人员劳动合同的", "县级以上人民政府劳动和社会保障部门", "改正", .unspecified⟩
theorem rule_f0fc8ef0cdff_36 (e : Evidence) :
    review check_f0fc8ef0cdff_36 e = .matched ↔ confirmed check_f0fc8ef0cdff_36 e :=
  matched_iff check_f0fc8ef0cdff_36 e
example : tests check_f0fc8ef0cdff_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十七条（节选）　违反本条例规定，科技人员所属单位未依法定或者未依约定对完成和转化职务科技成果做出重要贡献的科技人员给予奖励和报酬的，由该单位主管部门责令限期改正；
责令限期改正事项核对
-/
def check_42ea0b1b1720_47 : Rule :=
  ⟨"违反本条例规定，科技人员所属单位未依法定或者未依约定对完成和转化职务科技成果做出重要贡献的科技人员给予奖励和报酬的", "该单位主管部门", "改正", .deadline⟩
theorem rule_42ea0b1b1720_47 (e : Evidence) :
    review check_42ea0b1b1720_47 e = .matched ↔ confirmed check_42ea0b1b1720_47 e :=
  matched_iff check_42ea0b1b1720_47 e
example : tests check_42ea0b1b1720_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第五十七条（节选）　各级人民政府和县级以上人民政府有关部门违反本条例规定，不履行公共文化服务保障促进职责，或者滥用职权、玩忽职守、徇私舞弊的，由其上级机关责令限期改正；
责令限期改正事项核对
-/
def check_b66457cdcfc8_57 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门违反本条例规定，不履行公共文化服务保障促进职责，或者滥用职权、玩忽职守、徇私舞弊的", "其上级机关", "改正", .deadline⟩
theorem rule_b66457cdcfc8_57 (e : Evidence) :
    review check_b66457cdcfc8_57 e = .matched ↔ confirmed check_b66457cdcfc8_57 e :=
  matched_iff check_b66457cdcfc8_57 e
example : tests check_b66457cdcfc8_57 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第四十一条（节选）　相关部门、单位违反本条例第二十条、第二十二条规定，不依法履行职责的，由其主管部门、上级机关责令改正，
责令改正事项核对
-/
def check_88c8522c2377_41 : Rule :=
  ⟨"相关部门、单位违反本条例第二十条、第二十二条规定，不依法履行职责的", "其主管部门、上级机关", "改正", .unspecified⟩
theorem rule_88c8522c2377_41 (e : Evidence) :
    review check_88c8522c2377_41 e = .matched ↔ confirmed check_88c8522c2377_41 e :=
  matched_iff check_88c8522c2377_41 e
example : tests check_88c8522c2377_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十二条（节选）　违反本条例规定，未落实促进就业政策、建立公共就业服务体系、开展职业教育培训和就业援助工作的，由上级人民政府责令限期改正；
责令限期改正事项核对
-/
def check_c4e74e50d9c5_52 : Rule :=
  ⟨"违反本条例规定，未落实促进就业政策、建立公共就业服务体系、开展职业教育培训和就业援助工作的", "上级人民政府", "改正", .deadline⟩
theorem rule_c4e74e50d9c5_52 (e : Evidence) :
    review check_c4e74e50d9c5_52 e = .matched ↔ confirmed check_c4e74e50d9c5_52 e :=
  matched_iff check_c4e74e50d9c5_52 e
example : tests check_c4e74e50d9c5_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第五十一条（节选）　有关国家机关或者其他组织未履行本条例规定职责的，由其主管机关责令限期改正；
责令限期改正事项核对
-/
def check_2b4ffb3c0643_51 : Rule :=
  ⟨"有关国家机关或者其他组织未履行本条例规定职责的", "其主管机关", "改正", .deadline⟩
theorem rule_2b4ffb3c0643_51 (e : Evidence) :
    review check_2b4ffb3c0643_51 e = .matched ↔ confirmed check_2b4ffb3c0643_51 e :=
  matched_iff check_2b4ffb3c0643_51 e
example : tests check_2b4ffb3c0643_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第五十条（节选）　职业学校、职业培训机构在职业教育活动中违反本条例规定的，由县级以上人民政府教育行政部门或者其他有关部门责令改正；
责令改正事项核对
-/
def check_c0c90a627d25_50 : Rule :=
  ⟨"职业学校、职业培训机构在职业教育活动中违反本条例规定的", "县级以上人民政府教育行政部门或者其他有关部门", "改正", .unspecified⟩
theorem rule_c0c90a627d25_50 (e : Evidence) :
    review check_c0c90a627d25_50 e = .matched ↔ confirmed check_c0c90a627d25_50 e :=
  matched_iff check_c0c90a627d25_50 e
example : tests check_c0c90a627d25_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第五十一条（节选）　城市全日制公办中小学校拒不招收符合入学条件的务工人员子女入学的，由教育行政部门责令改正；
责令改正事项核对
-/
def check_22cf6d0080c0_51 : Rule :=
  ⟨"城市全日制公办中小学校拒不招收符合入学条件的务工人员子女入学的", "教育行政部门", "改正", .unspecified⟩
theorem rule_22cf6d0080c0_51 (e : Evidence) :
    review check_22cf6d0080c0_51 e = .matched ↔ confirmed check_22cf6d0080c0_51 e :=
  matched_iff check_22cf6d0080c0_51 e
example : tests check_22cf6d0080c0_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第四十二条（节选）　违反本条例规定，国有革命文物保护管理责任人未履行保护管理责任的，由县级以上人民政府文物行政部门责令改正，
责令改正事项核对
-/
def check_79fafb9e3bc0_42 : Rule :=
  ⟨"违反本条例规定，国有革命文物保护管理责任人未履行保护管理责任的", "县级以上人民政府文物行政部门", "改正", .unspecified⟩
theorem rule_79fafb9e3bc0_42 (e : Evidence) :
    review check_79fafb9e3bc0_42 e = .matched ↔ confirmed check_79fafb9e3bc0_42 e :=
  matched_iff check_79fafb9e3bc0_42 e
example : tests check_79fafb9e3bc0_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第五十三条（节选）　违反本条例第三十三条规定，在革命老区内违反规定引进、审批高耗能、高排放项目的，由上级人民政府及其有关部门责令改正；
责令改正事项核对
-/
def check_55b46a71c163_53 : Rule :=
  ⟨"违反本条例第三十三条规定，在革命老区内违反规定引进、审批高耗能、高排放项目的", "上级人民政府及其有关部门", "改正", .unspecified⟩
theorem rule_55b46a71c163_53 (e : Evidence) :
    review check_55b46a71c163_53 e = .matched ↔ confirmed check_55b46a71c163_53 e :=
  matched_iff check_55b46a71c163_53 e
example : tests check_55b46a71c163_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
