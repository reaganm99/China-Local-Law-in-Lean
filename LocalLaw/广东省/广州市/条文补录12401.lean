import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第四条（节选）　三方协商会议由同级劳动行政主管部门、总工会和企业代表组织派出相同数目的人员组成。
明列经办方与办理记录
-/
def check_a711f98c7327_4 : Rule :=
  ⟨"三方协商会议", "同级劳动行政主管部门、总工会和企业代表", .listed, "组织派出相同数目的人员组成"⟩
theorem rule_a711f98c7327_4 (e : Evidence) :
    recorded check_a711f98c7327_4 e = true ↔ e.inScope check_a711f98c7327_4.context = true ∧
      e.sameMatter = true ∧ required check_a711f98c7327_4 e :=
  recorded_iff check_a711f98c7327_4 e
example : tests check_a711f98c7327_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五十七条（节选）　幼儿园违反本条例第四十六条规定，收取费用的，由教育行政部门、市场监督管理部门按照《中华人民共和国教育法》《中华人民共和国价格法》等法律法规的规定予以处理。
明列经办方与办理记录
-/
def check_9d783a2744d0_57 : Rule :=
  ⟨"幼儿园违反本条例第四十六条规定，收取费用的，", "教育行政部门、市场监督管理部门", .listed, "按照《中华人民共和国教育法》《中华人民共和国价格法》等法律法规的规定予以处理"⟩
theorem rule_9d783a2744d0_57 (e : Evidence) :
    recorded check_9d783a2744d0_57 e = true ↔ e.inScope check_9d783a2744d0_57.context = true ∧
      e.sameMatter = true ∧ required check_9d783a2744d0_57 e :=
  recorded_iff check_9d783a2744d0_57 e
example : tests check_9d783a2744d0_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第五十二条（节选）　违反本条例第十一条、第十七条第三款、第三十条、第三十一条第一款、第三十二条第一款、第三十四条、第三十五条第一款、第三十九条、第四十二条第一款、第四十五条规定，由水务行政主管部门依照《城镇排水与污水处理条例》有关规定进行处理。
明列经办方与办理记录
-/
def check_a15888d3b283_52 : Rule :=
  ⟨"违反本条例第十一条、第十七条第三款、第三十条、第三十一条第一款、第三十二条第一款、第三十四条、第三十五条第一款、第三十九条、第四十二条第一款、第四十五条规定，", "水务行政主管部门", .listed, "依照《城镇排水与污水处理条例》有关规定进行处理"⟩
theorem rule_a15888d3b283_52 (e : Evidence) :
    recorded check_a15888d3b283_52 e = true ↔ e.inScope check_a15888d3b283_52.context = true ∧
      e.sameMatter = true ∧ required check_a15888d3b283_52 e :=
  recorded_iff check_a15888d3b283_52 e
example : tests check_a15888d3b283_52 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十六条（节选）　违反第二十一条第二款、第二十二条、第二十三条规定的，由工商行政管理部门依照工商管理有关法律、法规予以处理。
明列经办方与办理记录
-/
def check_32b2fa54186e_26 : Rule :=
  ⟨"违反第二十一条第二款、第二十二条、第二十三条规定的，", "工商行政管理部门", .listed, "依照工商管理有关法律、法规予以处理"⟩
theorem rule_32b2fa54186e_26 (e : Evidence) :
    recorded check_32b2fa54186e_26 e = true ↔ e.inScope check_32b2fa54186e_26.context = true ∧
      e.sameMatter = true ∧ required check_32b2fa54186e_26 e :=
  recorded_iff check_32b2fa54186e_26 e
example : tests check_32b2fa54186e_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第一百零六条（节选）　单位或者个人违反本条例第八十六条第一款规定的，由相关行政管理部门依法查处。
明列经办方与办理记录
-/
def check_0297df22a88d_106 : Rule :=
  ⟨"单位或者个人违反本条例第八十六条第一款规定的，", "相关行政管理部门", .listed, "依法查处"⟩
theorem rule_0297df22a88d_106 (e : Evidence) :
    recorded check_0297df22a88d_106 e = true ↔ e.inScope check_0297df22a88d_106.context = true ∧
      e.sameMatter = true ∧ required check_0297df22a88d_106 e :=
  recorded_iff check_0297df22a88d_106 e
example : tests check_0297df22a88d_106 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
