import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第四十七条（节选）　法人、非法人组织未经依法登记从事本条例第四条第二款规定司法鉴定业务的，由市司法行政部门责令停止违法活动，
责令停止事项核对
-/
def check_48d2c42b3aa9_47 : Rule :=
  ⟨"法人、非法人组织未经依法登记从事本条例第四条第二款规定司法鉴定业务的", "市司法行政部门", "停止违法活动", .unspecified⟩
theorem rule_48d2c42b3aa9_47 (e : Evidence) :
    review check_48d2c42b3aa9_47 e = .matched ↔ confirmed check_48d2c42b3aa9_47 e :=
  matched_iff check_48d2c42b3aa9_47 e
example : tests check_48d2c42b3aa9_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第八十八条（节选）　违反本条例第四十一条第一款、第四款规定，在本市使用的非道路移动机械向大气排放污染物超过规定排放标准或者排放明显可见黑烟的，由市或者区生态环境部门责令改正，
责令改正事项核对
-/
def check_8cf39f0bccc5_88 : Rule :=
  ⟨"违反本条例第四十一条第一款、第四款规定，在本市使用的非道路移动机械向大气排放污染物超过规定排放标准或者排放明显可见黑烟的", "市或者区生态环境部门", "改正", .unspecified⟩
theorem rule_8cf39f0bccc5_88 (e : Evidence) :
    review check_8cf39f0bccc5_88 e = .matched ↔ confirmed check_8cf39f0bccc5_88 e :=
  matched_iff check_8cf39f0bccc5_88 e
example : tests check_8cf39f0bccc5_88 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第三十二条（节选）　违反本办法第二十二条第二款规定的，由各级人民政府指定有关部门责令退还，
责令改正事项核对
-/
def check_ddc7d9b8d56c_32 : Rule :=
  ⟨"违反本办法第二十二条第二款规定的", "各级人民政府指定有关部门", "退还", .unspecified⟩
theorem rule_ddc7d9b8d56c_32 (e : Evidence) :
    review check_ddc7d9b8d56c_32 e = .matched ↔ confirmed check_ddc7d9b8d56c_32 e :=
  matched_iff check_ddc7d9b8d56c_32 e
example : tests check_ddc7d9b8d56c_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十六条（节选）　违反本条例规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的，由人力资源社会保障部门责令其改正；
责令改正事项核对
-/
def check_104aa92e6ec7_46 : Rule :=
  ⟨"违反本条例规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的", "人力资源社会保障部门", "其改正", .unspecified⟩
theorem rule_104aa92e6ec7_46 (e : Evidence) :
    review check_104aa92e6ec7_46 e = .matched ↔ confirmed check_104aa92e6ec7_46 e :=
  matched_iff check_104aa92e6ec7_46 e
example : tests check_104aa92e6ec7_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七十八条（节选）　违反本条例第三十九条规定，未依法取得排污许可证排放污染物或者未按照排污许可证要求排放污染物的，由市或者区生态环境部门责令改正，
责令改正事项核对
-/
def check_5065a928fc91_78 : Rule :=
  ⟨"违反本条例第三十九条规定，未依法取得排污许可证排放污染物或者未按照排污许可证要求排放污染物的", "市或者区生态环境部门", "改正", .unspecified⟩
theorem rule_5065a928fc91_78 (e : Evidence) :
    review check_5065a928fc91_78 e = .matched ↔ confirmed check_5065a928fc91_78 e :=
  matched_iff check_5065a928fc91_78 e
example : tests check_5065a928fc91_78 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第八十二条（节选）　违反本条例第五十条第一款规定，未按照规定建立、保存环境管理台账或者台账记载内容不完整、弄虚作假的，由市或者区生态环境部门责令改正，
责令改正事项核对
-/
def check_5065a928fc91_82 : Rule :=
  ⟨"违反本条例第五十条第一款规定，未按照规定建立、保存环境管理台账或者台账记载内容不完整、弄虚作假的", "市或者区生态环境部门", "改正", .unspecified⟩
theorem rule_5065a928fc91_82 (e : Evidence) :
    review check_5065a928fc91_82 e = .matched ↔ confirmed check_5065a928fc91_82 e :=
  matched_iff check_5065a928fc91_82 e
example : tests check_5065a928fc91_82 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十一条（节选）　违反本条例第二十条第三款规定，建设单位未在规定时间内完成配套绿化建设的，由市或者区绿化管理部门责令限期改正；
责令限期改正事项核对
-/
def check_56ed3d6c96c9_41 : Rule :=
  ⟨"违反本条例第二十条第三款规定，建设单位未在规定时间内完成配套绿化建设的", "市或者区绿化管理部门", "改正", .deadline⟩
theorem rule_56ed3d6c96c9_41 (e : Evidence) :
    review check_56ed3d6c96c9_41 e = .matched ↔ confirmed check_56ed3d6c96c9_41 e :=
  matched_iff check_56ed3d6c96c9_41 e
example : tests check_56ed3d6c96c9_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十三条（节选）　违反本条例第二十七条第一款规定，擅自迁移树木的，由市或者区绿化管理部门责令改正，
责令改正事项核对
-/
def check_56ed3d6c96c9_43 : Rule :=
  ⟨"违反本条例第二十七条第一款规定，擅自迁移树木的", "市或者区绿化管理部门", "改正", .unspecified⟩
theorem rule_56ed3d6c96c9_43 (e : Evidence) :
    review check_56ed3d6c96c9_43 e = .matched ↔ confirmed check_56ed3d6c96c9_43 e :=
  matched_iff check_56ed3d6c96c9_43 e
example : tests check_56ed3d6c96c9_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十五条（节选）　违反本条例第三十七条规定，损坏绿化或者绿化设施的，由市或者区绿化管理部门责令改正，
责令改正事项核对
-/
def check_56ed3d6c96c9_45 : Rule :=
  ⟨"违反本条例第三十七条规定，损坏绿化或者绿化设施的", "市或者区绿化管理部门", "改正", .unspecified⟩
theorem rule_56ed3d6c96c9_45 (e : Evidence) :
    review check_56ed3d6c96c9_45 e = .matched ↔ confirmed check_56ed3d6c96c9_45 e :=
  matched_iff check_56ed3d6c96c9_45 e
example : tests check_56ed3d6c96c9_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第九十四条（节选）　违反本条例第二十九条第一款规定，食品生产经营者未建立并执行临近保质期食品和食品添加剂管理制度的，由市场监督管理部门责令改正，
责令改正事项核对
-/
def check_aabc3adf7d85_94 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，食品生产经营者未建立并执行临近保质期食品和食品添加剂管理制度的", "市场监督管理部门", "改正", .unspecified⟩
theorem rule_aabc3adf7d85_94 (e : Evidence) :
    review check_aabc3adf7d85_94 e = .matched ↔ confirmed check_aabc3adf7d85_94 e :=
  matched_iff check_aabc3adf7d85_94 e
example : tests check_aabc3adf7d85_94 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百零三条（节选）　违反本条例第五十五条第一款、第二款规定，网络食品交易第三方平台提供者未对入网食品经营者进行实名登记、审查许可证或者未履行报告、停止提供网络交易平台服务等义务的，由市场监督管理部门责令改正，
责令改正事项核对
-/
def check_aabc3adf7d85_103 : Rule :=
  ⟨"违反本条例第五十五条第一款、第二款规定，网络食品交易第三方平台提供者未对入网食品经营者进行实名登记、审查许可证或者未履行报告、停止提供网络交易平台服务等义务的", "市场监督管理部门", "改正", .unspecified⟩
theorem rule_aabc3adf7d85_103 (e : Evidence) :
    review check_aabc3adf7d85_103 e = .matched ↔ confirmed check_aabc3adf7d85_103 e :=
  matched_iff check_aabc3adf7d85_103 e
example : tests check_aabc3adf7d85_103 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第四十一条（节选）　违反本条例规定，港口行政管理部门不依法履行职责的，由其上级机关或者监察机关责令改正；
责令改正事项核对
-/
def check_f3a39d0f87f2_41 : Rule :=
  ⟨"违反本条例规定，港口行政管理部门不依法履行职责的", "其上级机关或者监察机关", "改正", .unspecified⟩
theorem rule_f3a39d0f87f2_41 (e : Evidence) :
    review check_f3a39d0f87f2_41 e = .matched ↔ confirmed check_f3a39d0f87f2_41 e :=
  matched_iff check_f3a39d0f87f2_41 e
example : tests check_f3a39d0f87f2_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
