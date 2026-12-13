import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第二十一条（节选）　被督导单位及其有关人员有下列情形之一的，由教育督导机构通报批评并责令其改正；情节严重的，建议有关部门依法处理：（一）拒绝、阻挠教育督导机构及督学依法实施督导的；（二）弄虚作假、欺骗误导，影响督导活动正常进行的；（三）对督学和反映情况人员打击报复的；（四）拒不执行督导整改意见的；（五）其他严重妨碍督导活动的。
列举情形择一核对
-/
def check_841d0bc83b42_21 : Rule := ⟨"被督导单位及其有关人员有", "下列情形之一的，由教育督导机构通报批评并责令其改正；情节严重的，建议有关部门依法处理",
    "拒绝、阻挠教育督导机构及督学依法实施督导的", "弄虚作假、欺骗误导，影响督导活动正常进行的", ["对督学和反映情况人员打击报复的", "拒不执行督导整改意见的", "其他严重妨碍督导活动的"], some "其他严重妨碍督导活动的"⟩
theorem rule_841d0bc83b42_21 (e : Evidence) :
    review check_841d0bc83b42_21 e = .triggered ↔ hit check_841d0bc83b42_21 e :=
  hit_iff check_841d0bc83b42_21 e
example : tests check_841d0bc83b42_21 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第二十一条（节选）　违反本条例规定，有下列行为之一的，由财政等部门依法予以处罚、处分；构成犯罪的，依法追究刑事责任：（一）以虚报、冒领等手段骗取生态补偿资金的；（二）截留、挪用生态补偿资金的；（三）滞留生态补偿资金的；（四）其他违反规定使用生态补偿资金的。
列举行为择一核对
-/
def check_e4caa582a66f_21 : Rule := ⟨"违反本条例规定，有", "下列行为之一的，由财政等部门依法予以处罚、处分；构成犯罪的，依法追究刑事责任",
    "以虚报、冒领等手段骗取生态补偿资金的", "截留、挪用生态补偿资金的", ["滞留生态补偿资金的", "其他违反规定使用生态补偿资金的"], some "其他违反规定使用生态补偿资金的"⟩
theorem rule_e4caa582a66f_21 (e : Evidence) :
    review check_e4caa582a66f_21 e = .triggered ↔ hit check_e4caa582a66f_21 e :=
  hit_iff check_e4caa582a66f_21 e
example : tests check_e4caa582a66f_21 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
