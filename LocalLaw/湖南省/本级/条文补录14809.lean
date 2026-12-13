import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十一条（节选）　协商双方就协商内容达不成一致意见的，双方均可以以书面形式，向上一级工会或者工商业联合会、企业联合会等企业代表组织申请调解；调解不成的，可以再向有管辖权的人力资源和社会保障主管部门申请调解。
两处明示条件及对应事项核对
-/
def check_89b834292f78_31 : Rule :=
  ⟨"协商双方就协商内容达不成一致意见的", "双方均可以以书面形式，向上一级工会或者工商业联合会、企业联合会等企业代表组织申请调解", "调解不成的", "可以再向有管辖权的人力资源和社会保障主管部门申请调解", .independent⟩
theorem rule_89b834292f78_31 (e : Evidence) :
    ((review check_89b834292f78_31 e).1 = .refer check_89b834292f78_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_89b834292f78_31.first = .yes) ∧
    ((review check_89b834292f78_31 e).2 = .refer check_89b834292f78_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_89b834292f78_31.second = .yes ∧ additional check_89b834292f78_31 e = .yes) :=
  review_iff check_89b834292f78_31 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十二条（节选）　调解达成一致意见的，协商双方继续进行协商或者签订工资集体协议草案；调解达不成一致意见，协商期限届满的，本次协商终止。
两处明示条件及对应事项核对
-/
def check_89b834292f78_32 : Rule :=
  ⟨"调解达成一致意见的", "协商双方继续进行协商或者签订工资集体协议草案", "调解达不成一致意见，协商期限届满的", "本次协商终止", .independent⟩
theorem rule_89b834292f78_32 (e : Evidence) :
    ((review check_89b834292f78_32 e).1 = .refer check_89b834292f78_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_89b834292f78_32.first = .yes) ∧
    ((review check_89b834292f78_32 e).2 = .refer check_89b834292f78_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_89b834292f78_32.second = .yes ∧ additional check_89b834292f78_32 e = .yes) :=
  review_iff check_89b834292f78_32 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_32 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十七条（节选）　因履行工资集体协议发生争议，当事人协商解决不成的，可以向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
两处明示条件及对应事项核对
-/
def check_89b834292f78_37 : Rule :=
  ⟨"因履行工资集体协议发生争议，当事人协商解决不成的", "可以向劳动争议仲裁委员会申请仲裁", "对仲裁裁决不服的", "可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼", .independent⟩
theorem rule_89b834292f78_37 (e : Evidence) :
    ((review check_89b834292f78_37 e).1 = .refer check_89b834292f78_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_89b834292f78_37.first = .yes) ∧
    ((review check_89b834292f78_37 e).2 = .refer check_89b834292f78_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_89b834292f78_37.second = .yes ∧ additional check_89b834292f78_37 e = .yes) :=
  review_iff check_89b834292f78_37 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十三条（节选）　违反本条例第十条第二款规定，中、小学校未按照规定开展每天一小时校园体育活动的，由县级以上人民政府教育主管部门责令改正；拒不改正的，对学校负责人和其他直接责任人员，依法给予处分。
后续条件和初始情形分开核对
-/
def check_b53a8b4113ec_33 : Rule :=
  ⟨"违反本条例第十条第二款规定，中、小学校未按照规定开展每天一小时校园体育活动的", "由县级以上人民政府教育主管部门责令改正", "拒不改正的", "对学校负责人和其他直接责任人员，依法给予处分", .later⟩
theorem rule_b53a8b4113ec_33 (e : Evidence) :
    ((review check_b53a8b4113ec_33 e).1 = .refer check_b53a8b4113ec_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b53a8b4113ec_33.first = .yes) ∧
    ((review check_b53a8b4113ec_33 e).2 = .refer check_b53a8b4113ec_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b53a8b4113ec_33.second = .yes ∧ additional check_b53a8b4113ec_33 e = .yes) :=
  review_iff check_b53a8b4113ec_33 e
set_option maxRecDepth 4096 in
example : tests check_b53a8b4113ec_33 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第六条（节选）　房屋所有权人与房屋使用人不一致的，房屋所有权人与房屋使用人按照约定承担房屋使用安全责任；没有约定或者约定不明的，房屋所有权人承担房屋使用安全责任。
两处明示条件及对应事项核对
-/
def check_908427f30307_6 : Rule :=
  ⟨"房屋所有权人与房屋使用人不一致的", "房屋所有权人与房屋使用人按照约定承担房屋使用安全责任", "没有约定或者约定不明的", "房屋所有权人承担房屋使用安全责任", .independent⟩
theorem rule_908427f30307_6 (e : Evidence) :
    ((review check_908427f30307_6 e).1 = .refer check_908427f30307_6.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_908427f30307_6.first = .yes) ∧
    ((review check_908427f30307_6 e).2 = .refer check_908427f30307_6.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_908427f30307_6.second = .yes ∧ additional check_908427f30307_6 e = .yes) :=
  review_iff check_908427f30307_6 e
set_option maxRecDepth 4096 in
example : tests check_908427f30307_6 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十条（节选）　入伍前为机关、团体、企业事业单位职工的，原单位应予复工、复职；入伍前是高等学校学生的，原学校应予复学。
两处明示条件及对应事项核对
-/
def check_aee67845f267_30 : Rule :=
  ⟨"入伍前为机关、团体、企业事业单位职工的", "原单位应予复工、复职", "入伍前是高等学校学生的", "原学校应予复学", .independent⟩
theorem rule_aee67845f267_30 (e : Evidence) :
    ((review check_aee67845f267_30 e).1 = .refer check_aee67845f267_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aee67845f267_30.first = .yes) ∧
    ((review check_aee67845f267_30 e).2 = .refer check_aee67845f267_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aee67845f267_30.second = .yes ∧ additional check_aee67845f267_30 e = .yes) :=
  review_iff check_aee67845f267_30 e
set_option maxRecDepth 4096 in
example : tests check_aee67845f267_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
