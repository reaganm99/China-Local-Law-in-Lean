import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_cbc36c1f145c_40 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_cbc36c1f145c_40 (e : Evidence) :
    review check_cbc36c1f145c_40 e = .recorded ↔ e.scope check_cbc36c1f145c_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cbc36c1f145c_40 e = .yes ∧ e.office check_cbc36c1f145c_40.handling = .yes ∧
      e.action check_cbc36c1f145c_40.handling = .yes :=
  recorded_iff check_cbc36c1f145c_40 e
example : tests check_cbc36c1f145c_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十四条（节选）　经营者自取得公共汽车客运线路经营权后超过六个月未开展运营的，由市或者县（市）公共交通管理机构无偿收回该公共汽车客运线路经营权。
明示前提的承办核对
-/
def check_d2495461dbe2_24 : Rule :=
  ⟨"经营者自取得公共汽车客运线路经营权后超过六个月未开展运营的", .ifCase, "市或者县（市）公共交通管理机构无偿收回该公共汽车客运线路经营权"⟩
theorem rule_d2495461dbe2_24 (e : Evidence) :
    review check_d2495461dbe2_24 e = .recorded ↔ e.scope check_d2495461dbe2_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d2495461dbe2_24 e = .yes ∧ e.office check_d2495461dbe2_24.handling = .yes ∧
      e.action check_d2495461dbe2_24.handling = .yes :=
  recorded_iff check_d2495461dbe2_24 e
example : tests check_d2495461dbe2_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十三条（节选）　城市公共排水设施，按照管理权限，由市或者区城市排水管理机构负责维护。
明列事项的承办核对
-/
def check_e391dbe112de_23 : Rule :=
  ⟨"城市公共排水设施，按照管理权限", .matter, "市或者区城市排水管理机构负责维护"⟩
theorem rule_e391dbe112de_23 (e : Evidence) :
    review check_e391dbe112de_23 e = .recorded ↔ e.scope check_e391dbe112de_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e391dbe112de_23 e = .yes ∧ e.office check_e391dbe112de_23.handling = .yes ∧
      e.action check_e391dbe112de_23.handling = .yes :=
  recorded_iff check_e391dbe112de_23 e
example : tests check_e391dbe112de_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十六条（节选）　《工会劳动法律监督意见书》和《工会劳动法律监督建议书》，由工会主席或者副主席签发。
明列事项的承办核对
-/
def check_fe5935cf430c_16 : Rule :=
  ⟨"《工会劳动法律监督意见书》和《工会劳动法律监督建议书》", .matter, "工会主席或者副主席签发"⟩
theorem rule_fe5935cf430c_16 (e : Evidence) :
    review check_fe5935cf430c_16 e = .recorded ↔ e.scope check_fe5935cf430c_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fe5935cf430c_16 e = .yes ∧ e.office check_fe5935cf430c_16.handling = .yes ∧
      e.action check_fe5935cf430c_16.handling = .yes :=
  recorded_iff check_fe5935cf430c_16 e
example : tests check_fe5935cf430c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十六条（节选）　对饮用水水源保护区和准保护区内不能确定责任人的污染源，由所在地区、县（市）人民政府组织有关部门予以清理。
明列事项的承办核对
-/
def check_f52b376657da_26 : Rule :=
  ⟨"对饮用水水源保护区和准保护区内不能确定责任人的污染源", .matter, "所在地区、县（市）人民政府组织有关部门予以清理"⟩
theorem rule_f52b376657da_26 (e : Evidence) :
    review check_f52b376657da_26 e = .recorded ↔ e.scope check_f52b376657da_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f52b376657da_26 e = .yes ∧ e.office check_f52b376657da_26.handling = .yes ∧
      e.action check_f52b376657da_26.handling = .yes :=
  recorded_iff check_f52b376657da_26 e
example : tests check_f52b376657da_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十条（节选）　城市道路、绿地、广场、排水防涝等市政公用设施中的海绵城市设施，由市或者区、县（市）有关主管部门或者其委托的专业单位负责运行与维护。
明列事项的承办核对
-/
def check_a94f6905ce35_20 : Rule :=
  ⟨"城市道路、绿地、广场、排水防涝等市政公用设施中的海绵城市设施", .matter, "市或者区、县（市）有关主管部门或者其委托的专业单位负责运行与维护"⟩
theorem rule_a94f6905ce35_20 (e : Evidence) :
    review check_a94f6905ce35_20 e = .recorded ↔ e.scope check_a94f6905ce35_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a94f6905ce35_20 e = .yes ∧ e.office check_a94f6905ce35_20.handling = .yes ∧
      e.action check_a94f6905ce35_20.handling = .yes :=
  recorded_iff check_a94f6905ce35_20 e
example : tests check_a94f6905ce35_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
