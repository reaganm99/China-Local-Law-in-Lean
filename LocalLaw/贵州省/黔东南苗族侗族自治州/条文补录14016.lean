import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三条（节选）　具体范围由州人民政府依据有关规定及㵲阳河生态环境管理保护需要组织划定，并向社会公布。
指定主体实际经办的核对
-/
def check_5a1b3fc336a1_3 : Rule :=
  ⟨"具体范围由", "州人民政府", "依据有关规定及㵲阳河生态环境管理保护需要组织划定，并向社会公布", .routine⟩
theorem rule_5a1b3fc336a1_3 (e : Evidence) :
    completed check_5a1b3fc336a1_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a1b3fc336a1_3.scope = .yes ∧
    e.identity check_5a1b3fc336a1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a1b3fc336a1_3.office check_5a1b3fc336a1_3.task = .yes ∧
    e.recorded check_5a1b3fc336a1_3.office check_5a1b3fc336a1_3.task = .yes ∧ routeCheck check_5a1b3fc336a1_3.route e = .yes :=
  completed_iff check_5a1b3fc336a1_3 e
example : tests check_5a1b3fc336a1_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第六条（节选）　鼓励、支持㵲阳河流域内村民委员会、居民委员会等群众自治组织依法制定村民公约、居民公约，协助做好㵲阳河流域管理保护工作，引导㵲阳河流域村民、居民保护生态环境。
指定主体实际经办的核对
-/
def check_5a1b3fc336a1_6 : Rule :=
  ⟨"鼓励、支持㵲阳河流域内村民委员会、居民委员会等群众自治组织", "鼓励、支持㵲阳河流域内村民委员会、居民委员会等群众自治组织", "依法制定村民公约、居民公约，协助做好㵲阳河流域管理保护工作，引导㵲阳河流域村民、居民保护生态环境", .routine⟩
theorem rule_5a1b3fc336a1_6 (e : Evidence) :
    completed check_5a1b3fc336a1_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a1b3fc336a1_6.scope = .yes ∧
    e.identity check_5a1b3fc336a1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a1b3fc336a1_6.office check_5a1b3fc336a1_6.task = .yes ∧
    e.recorded check_5a1b3fc336a1_6.office check_5a1b3fc336a1_6.task = .yes ∧ routeCheck check_5a1b3fc336a1_6.route e = .yes :=
  completed_iff check_5a1b3fc336a1_6 e
example : tests check_5a1b3fc336a1_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第七条（节选）　流域内各级人民政府对㵲阳河流域的管理保护实行河长制，分级分段组织领导本行政区域内㵲阳河的管理保护工作。
指定主体实际经办的核对
-/
def check_5a1b3fc336a1_7 : Rule :=
  ⟨"流域内各级人民政府", "流域内各级人民政府", "对㵲阳河流域的管理保护实行河长制，分级分段组织领导本行政区域内㵲阳河的管理保护工作", .routine⟩
theorem rule_5a1b3fc336a1_7 (e : Evidence) :
    completed check_5a1b3fc336a1_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a1b3fc336a1_7.scope = .yes ∧
    e.identity check_5a1b3fc336a1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a1b3fc336a1_7.office check_5a1b3fc336a1_7.task = .yes ∧
    e.recorded check_5a1b3fc336a1_7.office check_5a1b3fc336a1_7.task = .yes ∧ routeCheck check_5a1b3fc336a1_7.route e = .yes :=
  completed_iff check_5a1b3fc336a1_7 e
example : tests check_5a1b3fc336a1_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十三条（节选）　州、流域内县级人民政府鼓励、支持公民、法人和其他组织依法参与㵲阳河流域的管理保护。
指定主体实际经办的核对
-/
def check_5a1b3fc336a1_13 : Rule :=
  ⟨"州、流域内县级人民政府鼓励、支持公民、法人和其他组织", "州、流域内县级人民政府鼓励、支持公民、法人和其他组织", "依法参与㵲阳河流域的管理保护", .routine⟩
theorem rule_5a1b3fc336a1_13 (e : Evidence) :
    completed check_5a1b3fc336a1_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a1b3fc336a1_13.scope = .yes ∧
    e.identity check_5a1b3fc336a1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a1b3fc336a1_13.office check_5a1b3fc336a1_13.task = .yes ∧
    e.recorded check_5a1b3fc336a1_13.office check_5a1b3fc336a1_13.task = .yes ∧ routeCheck check_5a1b3fc336a1_13.route e = .yes :=
  completed_iff check_5a1b3fc336a1_13 e
example : tests check_5a1b3fc336a1_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十七条（节选）　州人民政府生态环境主管部门负责组织㵲阳河地表水水质监测，并将监测结果定期向社会公布。
指定主体实际经办的核对
-/
def check_5a1b3fc336a1_37 : Rule :=
  ⟨"州人民政府生态环境主管部门", "州人民政府生态环境主管部门", "负责组织㵲阳河地表水水质监测，并将监测结果定期向社会公布", .routine⟩
theorem rule_5a1b3fc336a1_37 (e : Evidence) :
    completed check_5a1b3fc336a1_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a1b3fc336a1_37.scope = .yes ∧
    e.identity check_5a1b3fc336a1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a1b3fc336a1_37.office check_5a1b3fc336a1_37.task = .yes ∧
    e.recorded check_5a1b3fc336a1_37.office check_5a1b3fc336a1_37.task = .yes ∧ routeCheck check_5a1b3fc336a1_37.route e = .yes :=
  completed_iff check_5a1b3fc336a1_37 e
example : tests check_5a1b3fc336a1_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十八条（节选）　黔东南州人民政府根据本条例制定实施细则。
指定主体实际经办的核对
-/
def check_5a1b3fc336a1_58 : Rule :=
  ⟨"黔东南州人民政府", "黔东南州人民政府", "根据本条例制定实施细则", .routine⟩
theorem rule_5a1b3fc336a1_58 (e : Evidence) :
    completed check_5a1b3fc336a1_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a1b3fc336a1_58.scope = .yes ∧
    e.identity check_5a1b3fc336a1_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a1b3fc336a1_58.office check_5a1b3fc336a1_58.task = .yes ∧
    e.recorded check_5a1b3fc336a1_58.office check_5a1b3fc336a1_58.task = .yes ∧ routeCheck check_5a1b3fc336a1_58.route e = .yes :=
  completed_iff check_5a1b3fc336a1_58 e
example : tests check_5a1b3fc336a1_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十三条（节选）　乡村卫生公厕、垃圾和污水处理等乡村清洁设施无产权人、管理人的，由村（居）民委员会负责日常管理和维护。
指定主体实际经办的核对
-/
def check_1b92b0c33d88_23 : Rule :=
  ⟨"乡村卫生公厕、垃圾和污水处理等乡村清洁设施无产权人、管理人的，由", "村（居）民委员会", "负责日常管理和维护", .routine⟩
theorem rule_1b92b0c33d88_23 (e : Evidence) :
    completed check_1b92b0c33d88_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_1b92b0c33d88_23.scope = .yes ∧
    e.identity check_1b92b0c33d88_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1b92b0c33d88_23.office check_1b92b0c33d88_23.task = .yes ∧
    e.recorded check_1b92b0c33d88_23.office check_1b92b0c33d88_23.task = .yes ∧ routeCheck check_1b92b0c33d88_23.route e = .yes :=
  completed_iff check_1b92b0c33d88_23 e
example : tests check_1b92b0c33d88_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第五条（节选）　自治州和从江县、榕江县人民政府设立梯田产业发展资金，加大对月亮山梯田保护区域发展的资金支持。
指定主体实际经办的核对
-/
def check_97375c274624_5 : Rule :=
  ⟨"自治州和从江县、榕江县人民政府", "自治州和从江县、榕江县人民政府", "设立梯田产业发展资金，加大对月亮山梯田保护区域发展的资金支持", .routine⟩
theorem rule_97375c274624_5 (e : Evidence) :
    completed check_97375c274624_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_97375c274624_5.scope = .yes ∧
    e.identity check_97375c274624_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97375c274624_5.office check_97375c274624_5.task = .yes ∧
    e.recorded check_97375c274624_5.office check_97375c274624_5.task = .yes ∧ routeCheck check_97375c274624_5.route e = .yes :=
  completed_iff check_97375c274624_5 e
example : tests check_97375c274624_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第八条（节选）　村民委员会协助相关部门依法做好梯田保护的巡查、报告等相关工作。
指定主体实际经办的核对
-/
def check_97375c274624_8 : Rule :=
  ⟨"村民委员会协助相关部门", "村民委员会协助相关部门", "依法做好梯田保护的巡查、报告等相关工作", .routine⟩
theorem rule_97375c274624_8 (e : Evidence) :
    completed check_97375c274624_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_97375c274624_8.scope = .yes ∧
    e.identity check_97375c274624_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97375c274624_8.office check_97375c274624_8.task = .yes ∧
    e.recorded check_97375c274624_8.office check_97375c274624_8.task = .yes ∧ routeCheck check_97375c274624_8.route e = .yes :=
  completed_iff check_97375c274624_8 e
example : tests check_97375c274624_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十三条（节选）　月亮山自然保护区、从江加榜梯田国家湿地公园和梯田保护区的具体范围，由自治州人民政府按照月亮山梯田保护与发展总体规划组织从江县、榕江县人民政府划定，并向社会公布。
指定主体实际经办的核对
-/
def check_97375c274624_13 : Rule :=
  ⟨"月亮山自然保护区、从江加榜梯田国家湿地公园和梯田保护区的具体范围，由", "自治州人民政府", "按照月亮山梯田保护与发展总体规划组织从江县、榕江县人民政府划定，并向社会公布", .routine⟩
theorem rule_97375c274624_13 (e : Evidence) :
    completed check_97375c274624_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_97375c274624_13.scope = .yes ∧
    e.identity check_97375c274624_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97375c274624_13.office check_97375c274624_13.task = .yes ∧
    e.recorded check_97375c274624_13.office check_97375c274624_13.task = .yes ∧ routeCheck check_97375c274624_13.route e = .yes :=
  completed_iff check_97375c274624_13 e
example : tests check_97375c274624_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第六条（节选）　鼓励和支持隆里所村民委员会制定古城保护村规民约，引导村民实行自我管理，提升基层治理服务水平。
指定主体实际经办的核对
-/
def check_7f70057ee054_6 : Rule :=
  ⟨"鼓励和支持隆里所村民委员会", "鼓励和支持隆里所村民委员会", "制定古城保护村规民约，引导村民实行自我管理，提升基层治理服务水平", .routine⟩
theorem rule_7f70057ee054_6 (e : Evidence) :
    completed check_7f70057ee054_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7f70057ee054_6.scope = .yes ∧
    e.identity check_7f70057ee054_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7f70057ee054_6.office check_7f70057ee054_6.task = .yes ∧
    e.recorded check_7f70057ee054_6.office check_7f70057ee054_6.task = .yes ∧ routeCheck check_7f70057ee054_6.route e = .yes :=
  completed_iff check_7f70057ee054_6 e
example : tests check_7f70057ee054_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
