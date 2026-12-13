import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四十九条（节选）　用人单位未按照规定缴纳残疾人就业保障金的，由财政部门责令限期缴纳；
责令限期改正事项核对
-/
def check_37f5db8a9828_49 : Rule :=
  ⟨"用人单位未按照规定缴纳残疾人就业保障金的", "财政部门", "缴纳", .deadline⟩
theorem rule_37f5db8a9828_49 (e : Evidence) :
    review check_37f5db8a9828_49 e = .matched ↔ confirmed check_37f5db8a9828_49 e :=
  matched_iff check_37f5db8a9828_49 e
example : tests check_37f5db8a9828_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七十五条（节选）　违反本条例规定，利用本省财政资金设立的研究开发机构、高等院校阻碍科技成果完成人依法转化职务科技成果、拒绝提供相关技术资料，或者未按照规定对完成、转化科技成果作出重要贡献的科技人员给予奖励、报酬的，由其主管部门责令限期改正；
责令限期改正事项核对
-/
def check_f0cd6d75015f_75 : Rule :=
  ⟨"违反本条例规定，利用本省财政资金设立的研究开发机构、高等院校阻碍科技成果完成人依法转化职务科技成果、拒绝提供相关技术资料，或者未按照规定对完成、转化科技成果作出重要贡献的科技人员给予奖励、报酬的", "其主管部门", "改正", .deadline⟩
theorem rule_f0cd6d75015f_75 (e : Evidence) :
    review check_f0cd6d75015f_75 e = .matched ↔ confirmed check_f0cd6d75015f_75 e :=
  matched_iff check_f0cd6d75015f_75 e
example : tests check_f0cd6d75015f_75 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第五十四条（节选）　公共图书馆违反本条例第四十七条，未能达到规定开放时长的，由文化主管部门责令限期整改；
责令限期改正事项核对
-/
def check_34b61cae5968_54 : Rule :=
  ⟨"公共图书馆违反本条例第四十七条，未能达到规定开放时长的", "文化主管部门", "整改", .deadline⟩
theorem rule_34b61cae5968_54 (e : Evidence) :
    review check_34b61cae5968_54 e = .matched ↔ confirmed check_34b61cae5968_54 e :=
  matched_iff check_34b61cae5968_54 e
example : tests check_34b61cae5968_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第一百零四条（节选）　国家机关以及承担未成年人保护工作的机构及其工作人员在未成年人保护工作中不依法履行职责的，由其所在单位或者上级主管部门责令改正；
责令改正事项核对
-/
def check_fc14fff78fca_104 : Rule :=
  ⟨"国家机关以及承担未成年人保护工作的机构及其工作人员在未成年人保护工作中不依法履行职责的", "其所在单位或者上级主管部门", "改正", .unspecified⟩
theorem rule_fc14fff78fca_104 (e : Evidence) :
    review check_fc14fff78fca_104 e = .matched ↔ confirmed check_fc14fff78fca_104 e :=
  matched_iff check_fc14fff78fca_104 e
example : tests check_fc14fff78fca_104 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第五十一条（节选）　违反本条例第二十九条第二款规定，在铁路桥梁下实施非法搭建建筑物、构筑物等危害铁路安全行为的，由自然资源、住房城乡建设、水行政、城市管理等部门按照管理权限责令改正，
责令改正事项核对
-/
def check_48c372b2187b_51 : Rule :=
  ⟨"违反本条例第二十九条第二款规定，在铁路桥梁下实施非法搭建建筑物、构筑物等危害铁路安全行为的", "自然资源、住房城乡建设、水行政、城市管理等部门按照管理权限", "改正", .unspecified⟩
theorem rule_48c372b2187b_51 (e : Evidence) :
    review check_48c372b2187b_51 e = .matched ↔ confirmed check_48c372b2187b_51 e :=
  matched_iff check_48c372b2187b_51 e
example : tests check_48c372b2187b_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
