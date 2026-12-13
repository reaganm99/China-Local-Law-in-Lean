import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第十二条（节选）　在四方井水库水域范围内，还禁止下列行为：（一）游泳、垂钓等可能污染水体的活动；（二）以租赁或者承包等形式从事生产经营活动；（三）设置与水源保护无关的码头；（四）驾驶、停靠与供水、防汛、应急以及水源保护无关的船舶、排筏等水上交通运输工具。
连续编号分项核对·列举禁令的行为命中
-/
def check_8c1344660cc4_12 : Rule :=
  ⟨"在四方井水库水域范围内，还禁止下列行为：", .prohibited, ["游泳、垂钓等可能污染水体的活动", "以租赁或者承包等形式从事生产经营活动", "设置与水源保护无关的码头", "驾驶、停靠与供水、防汛、应急以及水源保护无关的船舶、排筏等水上交通运输工具"]⟩
theorem rule_8c1344660cc4_12 (e : Evidence) :
    confirmed check_8c1344660cc4_12 e = true ↔ e.sameCase = true ∧ e.common check_8c1344660cc4_12.head = .yes ∧
      (∃ s ∈ check_8c1344660cc4_12.items, matched check_8c1344660cc4_12 e s = true) ∧
      (requiresAll check_8c1344660cc4_12.mode = true → ∀ s ∈ check_8c1344660cc4_12.items, accounted check_8c1344660cc4_12 e s = true) :=
  confirmed_iff check_8c1344660cc4_12 e
set_option maxRecDepth 4096 in
example : tests check_8c1344660cc4_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第二十七条（节选）　温汤地热水管理和保护的有关单位及其工作人员有以下行为之一的，由所在单位或者上级主管部门依据职权责令改正，并依法予以处分：(一)未执行已批准的地热水资源开发利用与保护规划的；(二)未按照规定合理核定采矿权人取水量的；(三)未制定温汤地热水的供应计划和水量分配方案的；(四)未执行已批准的温汤地热水的供应计划和水量分配方案的；(五)未依法履行监督职责，对应当制止和查处的违法行为不依法予以制止、查处，造成严重后果的；(六)其他徇私舞弊、滥用职权或者玩忽职守的行为。
连续编号分项核对·择一事由的触发
-/
def check_5d64c4002b64_27 : Rule :=
  ⟨"温汤地热水管理和保护的有关单位及其工作人员有以下行为之一的，由所在单位或者上级主管部门依据职权责令改正，并依法予以处分：", .reason, ["未执行已批准的地热水资源开发利用与保护规划的", "未按照规定合理核定采矿权人取水量的", "未制定温汤地热水的供应计划和水量分配方案的", "未执行已批准的温汤地热水的供应计划和水量分配方案的", "未依法履行监督职责，对应当制止和查处的违法行为不依法予以制止、查处，造成严重后果的", "其他徇私舞弊、滥用职权或者玩忽职守的行为"]⟩
theorem rule_5d64c4002b64_27 (e : Evidence) :
    confirmed check_5d64c4002b64_27 e = true ↔ e.sameCase = true ∧ e.common check_5d64c4002b64_27.head = .yes ∧
      (∃ s ∈ check_5d64c4002b64_27.items, matched check_5d64c4002b64_27 e s = true) ∧
      (requiresAll check_5d64c4002b64_27.mode = true → ∀ s ∈ check_5d64c4002b64_27.items, accounted check_5d64c4002b64_27 e s = true) :=
  confirmed_iff check_5d64c4002b64_27 e
set_option maxRecDepth 4096 in
example : tests check_5d64c4002b64_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第五条（节选）　宜春市明月山温泉风景名胜区管理委员会（以下简称宜春明月山管委会）是市人民政府的派出机构，在宜春明月山景区内主要履行以下职责：(一)宣传、贯彻有关风景名胜区保护和管理的法律、法规和规章；(二)参与编制、组织实施武功山风景名胜区规划；(三)制定、实施宜春明月山景区的具体保护和管理制度；(四)调查、鉴定和登记宜春明月山景区的景观、资源，建立相关档案，并对环境进行监测；(五)开展生态保护、文明旅游、科普教育等宣传活动；(六)规范、监督宜春明月山景区内的生产、建设、旅游、经营、交通等活动；(七)负责宜春明月山景区内有关单位的相关协调工作；(八)管理宜春明月山景区内基础设施及其他公共设施，改善服务条件；(九)依法查处宜春明月山景区内破坏景观、资源、环境和公共设施的违法行为；(十)履行市人民政府赋予的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_18a097ee3813_5 : Rule :=
  ⟨"宜春市明月山温泉风景名胜区管理委员会（以下简称宜春明月山管委会）是市人民政府的派出机构，在宜春明月山景区内主要履行以下职责：", .role, ["宣传、贯彻有关风景名胜区保护和管理的法律、法规和规章", "参与编制、组织实施武功山风景名胜区规划", "制定、实施宜春明月山景区的具体保护和管理制度", "调查、鉴定和登记宜春明月山景区的景观、资源，建立相关档案，并对环境进行监测", "开展生态保护、文明旅游、科普教育等宣传活动", "规范、监督宜春明月山景区内的生产、建设、旅游、经营、交通等活动", "负责宜春明月山景区内有关单位的相关协调工作", "管理宜春明月山景区内基础设施及其他公共设施，改善服务条件", "依法查处宜春明月山景区内破坏景观、资源、环境和公共设施的违法行为", "履行市人民政府赋予的其他职责"]⟩
theorem rule_18a097ee3813_5 (e : Evidence) :
    confirmed check_18a097ee3813_5 e = true ↔ e.sameCase = true ∧ e.common check_18a097ee3813_5.head = .yes ∧
      (∃ s ∈ check_18a097ee3813_5.items, matched check_18a097ee3813_5 e s = true) ∧
      (requiresAll check_18a097ee3813_5.mode = true → ∀ s ∈ check_18a097ee3813_5.items, accounted check_18a097ee3813_5 e s = true) :=
  confirmed_iff check_18a097ee3813_5 e
set_option maxRecDepth 4096 in
example : tests check_18a097ee3813_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
