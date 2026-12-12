import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十九条（节选）　地方性法规有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
列举情形择一核对
-/
def check_bfd4409ecff7_59 : Rule := ⟨"地方性法规有", "下列情况之一的，由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", [], none⟩
theorem rule_bfd4409ecff7_59 (e : Evidence) :
    review check_bfd4409ecff7_59 e = .triggered ↔ hit check_bfd4409ecff7_59 e :=
  hit_iff check_bfd4409ecff7_59 e
example : tests check_bfd4409ecff7_59 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第十六条（节选）　对于有下列情形之一的投诉，人社部门不予受理并告知投诉人：（一）投诉事项不属于劳动保障监察事项的；（二）投诉事项应当或者已经按照劳动争议处理程序申请仲裁，或者已经提起诉讼的；（三）投诉人不能提供被投诉用人单位的名称、住所以及合法权益受侵害的相关证据材料的；（四）投诉事项不属于本级人社部门管辖的；（五）投诉人未在二年内向人社部门投诉或者被投诉的违法行为在二年内未被人社部门发现的；（六）对同一事项投诉且已经人社部门依法受理的；（七）未按照规定补正投诉文书的;（八）法律、法规或者规章规定其他不予受理的情形。
列举情形择一核对
-/
def check_0827004afcca_16 : Rule := ⟨"对于有", "下列情形之一的投诉，人社部门不予受理并告知投诉人",
    "投诉事项不属于劳动保障监察事项的", "投诉事项应当或者已经按照劳动争议处理程序申请仲裁，或者已经提起诉讼的", ["投诉人不能提供被投诉用人单位的名称、住所以及合法权益受侵害的相关证据材料的", "投诉事项不属于本级人社部门管辖的", "投诉人未在二年内向人社部门投诉或者被投诉的违法行为在二年内未被人社部门发现的", "对同一事项投诉且已经人社部门依法受理的", "未按照规定补正投诉文书的", "法律、法规或者规章规定其他不予受理的情形"], some "法律、法规或者规章规定其他不予受理的情形"⟩
theorem rule_0827004afcca_16 (e : Evidence) :
    review check_0827004afcca_16 e = .triggered ↔ hit check_0827004afcca_16 e :=
  hit_iff check_0827004afcca_16 e
example : tests check_0827004afcca_16 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第二十三条（节选）　人社部门在劳动保障监察案件立案后经调查核实，对有下列情形之一的，应当撤销案件，有投诉人的，应当书面告知投诉人并说明理由：（一）违法情节轻微并且已改正的；（二）违法事实不能成立的；（三）被调查的用人单位依法宣告破产、解散、关闭，没有财产进行分配，并且没有相关义务承受人的；（四）不属于立案的人社部门管辖的；（五）不属于人社部门监察事项的；（六）应当通过劳动争议处理程序解决或者已经申请调解、仲裁或者提起诉讼的；（七）违反劳动保障法律、法规或者规章的行为在二年内未被举报、投诉的；（八）法律、法规或者规章规定应当撤销案件的其他情形。
列举情形择一核对
-/
def check_0827004afcca_23 : Rule := ⟨"人社部门在劳动保障监察案件立案后经调查核实，对有", "下列情形之一的，应当撤销案件，有投诉人的，应当书面告知投诉人并说明理由",
    "违法情节轻微并且已改正的", "违法事实不能成立的", ["被调查的用人单位依法宣告破产、解散、关闭，没有财产进行分配，并且没有相关义务承受人的", "不属于立案的人社部门管辖的", "不属于人社部门监察事项的", "应当通过劳动争议处理程序解决或者已经申请调解、仲裁或者提起诉讼的", "违反劳动保障法律、法规或者规章的行为在二年内未被举报、投诉的", "法律、法规或者规章规定应当撤销案件的其他情形"], some "法律、法规或者规章规定应当撤销案件的其他情形"⟩
theorem rule_0827004afcca_23 (e : Evidence) :
    review check_0827004afcca_23 e = .triggered ↔ hit check_0827004afcca_23 e :=
  hit_iff check_0827004afcca_23 e
example : tests check_0827004afcca_23 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第八条（节选）　有下列情况之一的，档案行政管理部门应当协助有关单位做好档案材料的收集、整理和归档工作：（一）行政区划的变动；（二）重要单位的建立、变更或者撤销；（三）列入市或者区、县（市）的重点建设工程、重大科学技术研究、重要技术改造和重要设备更新项目的立项；（四）举办或者承办具有重大影响的活动；（五）本系统或者辖区内发生的重大事件；（六）其他应当通报的事项。
列举情形择一核对
-/
def check_0dff670eab84_8 : Rule := ⟨"有", "下列情况之一的，档案行政管理部门应当协助有关单位做好档案材料的收集、整理和归档工作",
    "行政区划的变动", "重要单位的建立、变更或者撤销", ["列入市或者区、县（市）的重点建设工程、重大科学技术研究、重要技术改造和重要设备更新项目的立项", "举办或者承办具有重大影响的活动", "本系统或者辖区内发生的重大事件", "其他应当通报的事项"], some "其他应当通报的事项"⟩
theorem rule_0dff670eab84_8 (e : Evidence) :
    review check_0dff670eab84_8 e = .triggered ↔ hit check_0dff670eab84_8 e :=
  hit_iff check_0dff670eab84_8 e
example : tests check_0dff670eab84_8 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
