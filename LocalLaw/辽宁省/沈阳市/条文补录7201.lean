import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第九条（节选）　养犬实行许可证和年检制度。
制度运行与推行核对
-/
def check_c11c48ceb4c5_9 : Rule :=
  ⟨"养犬", .stated, "", .operate, none, "许可证和年检制度"⟩
theorem rule_c11c48ceb4c5_9 (e : Evidence) :
    review check_c11c48ceb4c5_9 e = .matched ↔ confirmed check_c11c48ceb4c5_9 e :=
  matched_iff check_c11c48ceb4c5_9 e
example : tests check_c11c48ceb4c5_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十五条（节选）　地铁运营管理机构和地铁运营单位应当分别建立投诉受理制度，
制度建设动作核对
-/
def check_7cf88e5d32b3_35 : Rule :=
  ⟨"地铁运营管理机构和地铁运营单位", .duty, "分别", .establish, none, "投诉受理制度"⟩
theorem rule_7cf88e5d32b3_35 (e : Evidence) :
    review check_7cf88e5d32b3_35 e = .matched ↔ confirmed check_7cf88e5d32b3_35 e :=
  matched_iff check_7cf88e5d32b3_35 e
example : tests check_7cf88e5d32b3_35 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第五条（节选）　城市供水依法实行特许经营制度和卫生许可制度。
制度运行与推行核对
-/
def check_f2d8f4d6441a_5 : Rule :=
  ⟨"城市供水", .stated, "依法", .operate, none, "特许经营制度和卫生许可制度"⟩
theorem rule_f2d8f4d6441a_5 (e : Evidence) :
    review check_f2d8f4d6441a_5 e = .matched ↔ confirmed check_f2d8f4d6441a_5 e :=
  matched_iff check_f2d8f4d6441a_5 e
example : tests check_f2d8f4d6441a_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十四条（节选）　城市排水实行许可证制度。
制度运行与推行核对
-/
def check_e391dbe112de_14 : Rule :=
  ⟨"城市排水", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_e391dbe112de_14 (e : Evidence) :
    review check_e391dbe112de_14 e = .matched ↔ confirmed check_e391dbe112de_14 e :=
  matched_iff check_e391dbe112de_14 e
example : tests check_e391dbe112de_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第十九条（节选）　建筑工程实行建筑工人实名制管理制度。
制度运行与推行核对
-/
def check_8c80b917b285_19 : Rule :=
  ⟨"建筑工程", .stated, "", .operate, none, "建筑工人实名制管理制度"⟩
theorem rule_8c80b917b285_19 (e : Evidence) :
    review check_8c80b917b285_19 e = .matched ↔ confirmed check_8c80b917b285_19 e :=
  matched_iff check_8c80b917b285_19 e
example : tests check_8c80b917b285_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第六条（节选）　市和区、县（市）人民政府实行水环境保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_f52b376657da_6 : Rule :=
  ⟨"市和区、县（市）人民政府", .stated, "", .operate, none, "水环境保护目标责任制和考核评价制度"⟩
theorem rule_f52b376657da_6 (e : Evidence) :
    review check_f52b376657da_6 e = .matched ↔ confirmed check_f52b376657da_6 e :=
  matched_iff check_f52b376657da_6 e
example : tests check_f52b376657da_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第十九条（节选）　本市实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_f52b376657da_19 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_f52b376657da_19 (e : Evidence) :
    review check_f52b376657da_19 e = .matched ↔ confirmed check_f52b376657da_19 e :=
  matched_iff check_f52b376657da_19 e
example : tests check_f52b376657da_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第十一条（节选）　本市建立行政保护、司法保护与社会保护相结合的知识产权保护体系，
制度建设动作核对
-/
def check_e39de1ad2ede_11 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "行政保护、司法保护与社会保护相结合的知识产权保护体系"⟩
theorem rule_e39de1ad2ede_11 (e : Evidence) :
    review check_e39de1ad2ede_11 e = .matched ↔ confirmed check_e39de1ad2ede_11 e :=
  matched_iff check_e39de1ad2ede_11 e
example : tests check_e39de1ad2ede_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十三条（节选）　本市公共信用信息实行目录制管理。
制度运行与推行核对
-/
def check_7964b1f8de6f_13 : Rule :=
  ⟨"本市公共信用信息", .stated, "", .operate, none, "目录制管理"⟩
theorem rule_7964b1f8de6f_13 (e : Evidence) :
    review check_7964b1f8de6f_13 e = .matched ↔ confirmed check_7964b1f8de6f_13 e :=
  matched_iff check_7964b1f8de6f_13 e
example : tests check_7964b1f8de6f_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十一条（节选）　严重失信主体实行名单管理制度。
制度运行与推行核对
-/
def check_7964b1f8de6f_31 : Rule :=
  ⟨"严重失信主体", .stated, "", .operate, none, "名单管理制度"⟩
theorem rule_7964b1f8de6f_31 (e : Evidence) :
    review check_7964b1f8de6f_31 e = .matched ↔ confirmed check_7964b1f8de6f_31 e :=
  matched_iff check_7964b1f8de6f_31 e
example : tests check_7964b1f8de6f_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十条（节选）　本市健全和完善知识产权保护制度，
制度建立和完善分项核对
-/
def check_c66ead70a2b7_50 : Rule :=
  ⟨"本市", .stated, "", .strengthen, (some .improve), "知识产权保护制度"⟩
theorem rule_c66ead70a2b7_50 (e : Evidence) :
    review check_c66ead70a2b7_50 e = .matched ↔ confirmed check_c66ead70a2b7_50 e :=
  matched_iff check_c66ead70a2b7_50 e
example : tests check_c66ead70a2b7_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .matched, .notMatched, .notMatched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
