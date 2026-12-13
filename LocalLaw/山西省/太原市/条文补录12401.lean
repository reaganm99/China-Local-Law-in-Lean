import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十六条（节选）　城镇无固定收入的人员和农民,因见义勇为负伤致残且完全丧失劳动能力的,由民政部门发给本人不低于当地居民或农民平均生活水平的生活费。
明列经办方与办理记录
-/
def check_86a89776543f_16 : Rule :=
  ⟨"城镇无固定收入的人员和农民,因见义勇为负伤致残且完全丧失劳动能力的,", "民政部门", .listed, "发给本人不低于当地居民或农民平均生活水平的生活费"⟩
theorem rule_86a89776543f_16 (e : Evidence) :
    recorded check_86a89776543f_16 e = true ↔ e.inScope check_86a89776543f_16.context = true ∧
      e.sameMatter = true ∧ required check_86a89776543f_16 e :=
  recorded_iff check_86a89776543f_16 e
example : tests check_86a89776543f_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三十九条（节选）　违反本条例规定，未按照规划和标准配套建设幼儿园的，由建设、规划和土地行政部门依照有关规定予以处理。
明列经办方与办理记录
-/
def check_b700a3725558_39 : Rule :=
  ⟨"违反本条例规定，未按照规划和标准配套建设幼儿园的，", "建设、规划和土地行政部门", .listed, "依照有关规定予以处理"⟩
theorem rule_b700a3725558_39 (e : Evidence) :
    recorded check_b700a3725558_39 e = true ↔ e.inScope check_b700a3725558_39.context = true ∧
      e.sameMatter = true ∧ required check_b700a3725558_39 e :=
  recorded_iff check_b700a3725558_39 e
example : tests check_b700a3725558_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第二十八条（节选）　对该单位主要负责人和直接责任人员，由有关部门依法给予处分。
明列经办方与办理记录
-/
def check_7eeae4dcf4f9_28 : Rule :=
  ⟨"对该单位主要负责人和直接责任人员，", "有关部门", .listed, "依法给予处分"⟩
theorem rule_7eeae4dcf4f9_28 (e : Evidence) :
    recorded check_7eeae4dcf4f9_28 e = true ↔ e.inScope check_7eeae4dcf4f9_28.context = true ∧
      e.sameMatter = true ∧ required check_7eeae4dcf4f9_28 e :=
  recorded_iff check_7eeae4dcf4f9_28 e
example : tests check_7eeae4dcf4f9_28 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十六条（节选）　违反本条例规定，擅自进行建设的，由规划行政管理部门按照《中华人民共和国城乡规划法》的有关规定处理。
明列经办方与办理记录
-/
def check_ce1786100d58_26 : Rule :=
  ⟨"违反本条例规定，擅自进行建设的，", "规划行政管理部门", .listed, "按照《中华人民共和国城乡规划法》的有关规定处理"⟩
theorem rule_ce1786100d58_26 (e : Evidence) :
    recorded check_ce1786100d58_26 e = true ↔ e.inScope check_ce1786100d58_26.context = true ∧
      e.sameMatter = true ∧ required check_ce1786100d58_26 e :=
  recorded_iff check_ce1786100d58_26 e
example : tests check_ce1786100d58_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三十八条（节选）　违反本条例规定，受援人以欺骗方式获得法律援助的，法律援助机构应当通知法律援助人员终止法律援助，由司法行政部门责令其按照收费标准，向提供法律服务的机构支付费用。
明列经办方与办理记录
-/
def check_7b021c09fea8_38 : Rule :=
  ⟨"违反本条例规定，受援人以欺骗方式获得法律援助的，法律援助机构应当通知法律援助人员终止法律援助，", "司法行政部门", .listed, "责令其按照收费标准，向提供法律服务的机构支付费用"⟩
theorem rule_7b021c09fea8_38 (e : Evidence) :
    recorded check_7b021c09fea8_38 e = true ↔ e.inScope check_7b021c09fea8_38.context = true ∧
      e.sameMatter = true ∧ required check_7b021c09fea8_38 e :=
  recorded_iff check_7b021c09fea8_38 e
example : tests check_7b021c09fea8_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第六十四条（节选）　市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为市人民政府规章同法律、行政法规和本省、市地方性法规相抵触，或者不适当的，可以向市人民代表大会常务委员会书面提出进行审查的要求，由市人民代表大会有关专门委员会、常务委员会工作机构进行审查、研究，并提出意见。
明列经办方与办理记录
-/
def check_ed9f88aacf0d_64 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为市人民政府规章同法律、行政法规和本省、市地方性法规相抵触，或者不适当的，可以向市人民代表大会常务委员会书面提出进行审查的要求，", "市人民代表大会有关专门委员会、常务委员会工作机构", .listed, "进行审查、研究，并提出意见"⟩
theorem rule_ed9f88aacf0d_64 (e : Evidence) :
    recorded check_ed9f88aacf0d_64 e = true ↔ e.inScope check_ed9f88aacf0d_64.context = true ∧
      e.sameMatter = true ∧ required check_ed9f88aacf0d_64 e :=
  recorded_iff check_ed9f88aacf0d_64 e
example : tests check_ed9f88aacf0d_64 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
