import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十八条（节选）　经营者应当执行价格监管规定，
同一记录办理事项核对
-/
def check_0549520b35d8_38 : Rule :=
  ⟨"经营者应当", false, .actExecute, "价格监管规定"⟩
theorem rule_0549520b35d8_38 (e : Evidence) :
    review check_0549520b35d8_38 e = .matched ↔ backed check_0549520b35d8_38 e :=
  matched_iff check_0549520b35d8_38 e
example : tests check_0549520b35d8_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四十二条（节选）　游泳、跳水、器械项目的教学、竞赛，应当配备足够数量、具有专业救护能力的人员现场看护。
同一记录办理事项核对
-/
def check_63f3a9233628_42 : Rule :=
  ⟨"游泳、跳水、器械项目的教学、竞赛，应当", false, .actEquip, "足够数量、具有专业救护能力的人员现场看护"⟩
theorem rule_63f3a9233628_42 (e : Evidence) :
    review check_63f3a9233628_42 e = .matched ↔ backed check_63f3a9233628_42 e :=
  matched_iff check_63f3a9233628_42 e
example : tests check_63f3a9233628_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十三条（节选）　在安全教育周期间学校应当采取多种形式对学生进行安全教育，
同一记录办理事项核对
-/
def check_63f3a9233628_53 : Rule :=
  ⟨"在安全教育周期间学校应当", false, .actTake, "多种形式对学生进行安全教育"⟩
theorem rule_63f3a9233628_53 (e : Evidence) :
    review check_63f3a9233628_53 e = .matched ↔ backed check_63f3a9233628_53 e :=
  matched_iff check_63f3a9233628_53 e
example : tests check_63f3a9233628_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十五条（节选）　大型活动承办者应当落实各项安全措施；
同一记录办理事项核对
-/
def check_622b7411ad0a_35 : Rule :=
  ⟨"大型活动承办者应当", false, .actImplement, "各项安全措施"⟩
theorem rule_622b7411ad0a_35 (e : Evidence) :
    review check_622b7411ad0a_35 e = .matched ↔ backed check_622b7411ad0a_35 e :=
  matched_iff check_622b7411ad0a_35 e
example : tests check_622b7411ad0a_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第五条（节选）　工会应当履行《工会法》和相关法律、法规规定的各项职责，
同一记录办理事项核对
-/
def check_9e380eab44db_5 : Rule :=
  ⟨"工会应当", false, .actFulfill, "《工会法》和相关法律、法规规定的各项职责"⟩
theorem rule_9e380eab44db_5 (e : Evidence) :
    review check_9e380eab44db_5 e = .matched ↔ backed check_9e380eab44db_5 e :=
  matched_iff check_9e380eab44db_5 e
example : tests check_9e380eab44db_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二十五条（节选）　对涉嫌重大违法问题或者执法中存在的普遍性、倾向性问题，有关专门委员会或者工作机构可以听取实施部门、机构的汇报，
同一记录可选事项核对
-/
def check_8fc50242d53c_25 : Rule :=
  ⟨"对涉嫌重大违法问题或者执法中存在的普遍性、倾向性问题，有关专门委员会或者工作机构可以", true, .actHear, "实施部门、机构的汇报"⟩
theorem rule_8fc50242d53c_25 (e : Evidence) :
    review check_8fc50242d53c_25 e = .matched ↔ backed check_8fc50242d53c_25 e :=
  matched_iff check_8fc50242d53c_25 e
example : tests check_8fc50242d53c_25 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十四条（节选）　人民法院依法为被告人指定辩护的，法律援助机构应当提供法律援助，
同一记录办理事项核对
-/
def check_f5ff2b8418a7_14 : Rule :=
  ⟨"人民法院依法为被告人指定辩护的，法律援助机构应当", false, .actSupply, "法律援助"⟩
theorem rule_f5ff2b8418a7_14 (e : Evidence) :
    review check_f5ff2b8418a7_14 e = .matched ↔ backed check_f5ff2b8418a7_14 e :=
  matched_iff check_f5ff2b8418a7_14 e
example : tests check_f5ff2b8418a7_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十一条（节选）　广播、电视、报刊、互联网等媒体应当开展生活垃圾分类管理公益宣传，
同一记录办理事项核对
-/
def check_c9757f2a337c_51 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "生活垃圾分类管理公益宣传"⟩
theorem rule_c9757f2a337c_51 (e : Evidence) :
    review check_c9757f2a337c_51 e = .matched ↔ backed check_c9757f2a337c_51 e :=
  matched_iff check_c9757f2a337c_51 e
example : tests check_c9757f2a337c_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二十三条（节选）　农产品生产者、经营者应当接受依法进行的监督抽查检测。
同一记录办理事项核对
-/
def check_cff8faa8eba1_23 : Rule :=
  ⟨"农产品生产者、经营者应当", false, .actUndergo, "依法进行的监督抽查检测"⟩
theorem rule_cff8faa8eba1_23 (e : Evidence) :
    review check_cff8faa8eba1_23 e = .matched ↔ backed check_cff8faa8eba1_23 e :=
  matched_iff check_cff8faa8eba1_23 e
example : tests check_cff8faa8eba1_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
