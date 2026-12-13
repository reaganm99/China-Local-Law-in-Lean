import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十条（节选）　市政设施的管理、养护、维修责任人，按照下列规定确定：（一）政府投资（含单位或者个人捐资）建设的市政设施，由市政设施管理行政主管部门负责；已经出让经营权的，在经营期内由经营单位负责；（二）单位或者个人投资建设的市政设施，由产权人或者使用管理人负责；（三）正在开发建设或者尚未移交的市政设施，由开发建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_cd6c3d1270a5_10 : Rule :=
  ⟨"市政设施的管理、养护、维修责任人，按照下列规定确定：", .candidate, ["政府投资（含单位或者个人捐资）建设的市政设施，由市政设施管理行政主管部门负责；已经出让经营权的，在经营期内由经营单位负责", "单位或者个人投资建设的市政设施，由产权人或者使用管理人负责", "正在开发建设或者尚未移交的市政设施，由开发建设单位负责"]⟩
theorem rule_cd6c3d1270a5_10 (e : Evidence) :
    confirmed check_cd6c3d1270a5_10 e = true ↔ e.sameCase = true ∧ e.common check_cd6c3d1270a5_10.head = .yes ∧
      (∃ s ∈ check_cd6c3d1270a5_10.items, matched check_cd6c3d1270a5_10 e s = true) ∧
      (requiresAll check_cd6c3d1270a5_10.mode = true → ∀ s ∈ check_cd6c3d1270a5_10.items, accounted check_cd6c3d1270a5_10 e s = true) :=
  confirmed_iff check_cd6c3d1270a5_10 e
set_option maxRecDepth 4096 in
example : tests check_cd6c3d1270a5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第四十八条（节选）　企事业单位和其他生产经营者存在以下违法情形，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：（一）未依法取得排污许可证排放污染物的；（二）不按照排污许可证的要求排放污染物的；（三）未依法取得污水排入排水管网许可证向城镇排水设施排放污水的；（四）不按照污水排入排水管网许可证的要求排放污水的；（五）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的。
连续编号分项核对·列举事项的分项归属
-/
def check_1a86ba00de2b_48 : Rule :=
  ⟨"企事业单位和其他生产经营者存在以下违法情形，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：", .candidate, ["未依法取得排污许可证排放污染物的", "不按照排污许可证的要求排放污染物的", "未依法取得污水排入排水管网许可证向城镇排水设施排放污水的", "不按照污水排入排水管网许可证的要求排放污水的", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的"]⟩
theorem rule_1a86ba00de2b_48 (e : Evidence) :
    confirmed check_1a86ba00de2b_48 e = true ↔ e.sameCase = true ∧ e.common check_1a86ba00de2b_48.head = .yes ∧
      (∃ s ∈ check_1a86ba00de2b_48.items, matched check_1a86ba00de2b_48 e s = true) ∧
      (requiresAll check_1a86ba00de2b_48.mode = true → ∀ s ∈ check_1a86ba00de2b_48.items, accounted check_1a86ba00de2b_48 e s = true) :=
  confirmed_iff check_1a86ba00de2b_48 e
set_option maxRecDepth 4096 in
example : tests check_1a86ba00de2b_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第四条（节选）　授予荣誉市民称号的程序按下列规定办理：（一）推荐单位征得被推荐人本人同意后，被推荐人属华侨、港澳同胞和外国人士的，向市人民政府外事侨务部门申报；属台湾同胞的，向市人民政府台湾事务部门申报；属其他市外人士的，向市人民政府办公室申报；（二）受理申报的部门收到申报后，应当征求有关单位意见，并提出初审意见，报市人民政府审核；（三）市人民政府审核同意后提请市人民代表大会常务委员会决定。
连续编号分项核对·列举事项的分项归属
-/
def check_86be86dab0b2_4 : Rule :=
  ⟨"授予荣誉市民称号的程序按下列规定办理：", .candidate, ["推荐单位征得被推荐人本人同意后，被推荐人属华侨、港澳同胞和外国人士的，向市人民政府外事侨务部门申报；属台湾同胞的，向市人民政府台湾事务部门申报；属其他市外人士的，向市人民政府办公室申报", "受理申报的部门收到申报后，应当征求有关单位意见，并提出初审意见，报市人民政府审核", "市人民政府审核同意后提请市人民代表大会常务委员会决定"]⟩
theorem rule_86be86dab0b2_4 (e : Evidence) :
    confirmed check_86be86dab0b2_4 e = true ↔ e.sameCase = true ∧ e.common check_86be86dab0b2_4.head = .yes ∧
      (∃ s ∈ check_86be86dab0b2_4.items, matched check_86be86dab0b2_4 e s = true) ∧
      (requiresAll check_86be86dab0b2_4.mode = true → ∀ s ∈ check_86be86dab0b2_4.items, accounted check_86be86dab0b2_4 e s = true) :=
  confirmed_iff check_86be86dab0b2_4 e
set_option maxRecDepth 4096 in
example : tests check_86be86dab0b2_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
