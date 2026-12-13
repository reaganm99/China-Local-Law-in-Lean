import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十条（节选）　听证会设主持人一名，由听证机构负责人担任；
事项与原文指定办理方
-/
def check_159bd244cdb1_10 : Rule :=
  ⟨"听证会设主持人一名，", "由听证机构负责人担任", .assignment⟩
theorem rule_159bd244cdb1_10 (e : Evidence) :
    applyRule check_159bd244cdb1_10 e = result check_159bd244cdb1_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_159bd244cdb1_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_159bd244cdb1_10.response = .yes :=
  triggered_iff check_159bd244cdb1_10 e
example : tests check_159bd244cdb1_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第五十条（节选）　危险犬只目录由市公安机关会同市农业（畜牧）部门、相关行业协会确定，并向社会公布。
事项与原文指定办理方
-/
def check_ec363f4c69fb_50 : Rule :=
  ⟨"危险犬只目录", "由市公安机关会同市农业（畜牧）部门、相关行业协会确定，并向社会公布", .assignment⟩
theorem rule_ec363f4c69fb_50 (e : Evidence) :
    applyRule check_ec363f4c69fb_50 e = result check_ec363f4c69fb_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ec363f4c69fb_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ec363f4c69fb_50.response = .yes :=
  triggered_iff check_ec363f4c69fb_50 e
example : tests check_ec363f4c69fb_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十九条（节选）　地下管线综合信息管理平台由市城乡建设主管部门负责建设、维护和管理，遵循资源整合、标准统一、及时准确、综合利用和安全保密的原则。
事项与原文指定办理方
-/
def check_526bc4b7236d_29 : Rule :=
  ⟨"地下管线综合信息管理平台", "由市城乡建设主管部门负责建设、维护和管理，遵循资源整合、标准统一、及时准确、综合利用和安全保密的原则", .assignment⟩
theorem rule_526bc4b7236d_29 (e : Evidence) :
    applyRule check_526bc4b7236d_29 e = result check_526bc4b7236d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_526bc4b7236d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_526bc4b7236d_29.response = .yes :=
  triggered_iff check_526bc4b7236d_29 e
example : tests check_526bc4b7236d_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第五条（节选）　具体道路、时间、车辆种类等，由市公安机关交通管理部门确定并予以公告。
事项与原文指定办理方
-/
def check_35bf5e19674b_5 : Rule :=
  ⟨"具体道路、时间、车辆种类等，", "由市公安机关交通管理部门确定并予以公告", .assignment⟩
theorem rule_35bf5e19674b_5 (e : Evidence) :
    applyRule check_35bf5e19674b_5 e = result check_35bf5e19674b_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35bf5e19674b_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35bf5e19674b_5.response = .yes :=
  triggered_iff check_35bf5e19674b_5 e
example : tests check_35bf5e19674b_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十八条（节选）　医疗卫生机构违反本条例第九条、第二十二条规定，由卫生健康部门责令改正；
事项与原文指定办理方
-/
def check_7017398b2769_38 : Rule :=
  ⟨"医疗卫生机构违反本条例第九条、第二十二条规定，", "由卫生健康部门责令改正", .assignment⟩
theorem rule_7017398b2769_38 (e : Evidence) :
    applyRule check_7017398b2769_38 e = result check_7017398b2769_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7017398b2769_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7017398b2769_38.response = .yes :=
  triggered_iff check_7017398b2769_38 e
example : tests check_7017398b2769_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第四十五条（节选）　违反本条例第三十条第四项规定，由农业农村行政主管部门依法处罚。
事项与原文指定办理方
-/
def check_93c037c72ffe_45 : Rule :=
  ⟨"违反本条例第三十条第四项规定，", "由农业农村行政主管部门依法处罚", .assignment⟩
theorem rule_93c037c72ffe_45 (e : Evidence) :
    applyRule check_93c037c72ffe_45 e = result check_93c037c72ffe_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_93c037c72ffe_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_93c037c72ffe_45.response = .yes :=
  triggered_iff check_93c037c72ffe_45 e
example : tests check_93c037c72ffe_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第三十四条（节选）　推广使用配送、巡检、零售、环卫等专用作业的功能型无人设备参照本条例执行，具体办法由市工业和信息化部门会同公安机关交通管理、交通运输、城市管理、市场监督管理等有关部门制定。
事项与原文指定办理方
-/
def check_4f34282a3343_34 : Rule :=
  ⟨"推广使用配送、巡检、零售、环卫等专用作业的功能型无人设备参照本条例执行，具体办法", "由市工业和信息化部门会同公安机关交通管理、交通运输、城市管理、市场监督管理等有关部门制定", .assignment⟩
theorem rule_4f34282a3343_34 (e : Evidence) :
    applyRule check_4f34282a3343_34 e = result check_4f34282a3343_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f34282a3343_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f34282a3343_34.response = .yes :=
  triggered_iff check_4f34282a3343_34 e
example : tests check_4f34282a3343_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
