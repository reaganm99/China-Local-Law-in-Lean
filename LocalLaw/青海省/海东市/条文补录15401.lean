import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四条（节选）　本条例保护的河湟文化包括：（一）传统戏剧、曲艺、音乐、舞蹈、绘画、雕塑、书法、民间文学、医药、体育等；（二）民间节庆、传统礼仪等民俗活动；（三）河湟地区特有的语言；（四）民间民居、服饰、用具；（五）青稞酒、青绣、特色食品、农耕工具等传统工艺和制作技术，工艺美术珍品；（六）历史文化名村、传统村落、少数民族特色村寨；（七）红色文化、革命史迹；（八）历史建筑、城址遗存、传统街巷、历史地段、传统地名；（九）反映河湟地区社会发展和社会变迁的重大历史事件、历史文化名人的典籍、档案、书画音像、手稿抄本、口传文化等资料；（十）其他需要保护的河湟文化事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1d37096abfea_4 : Rule :=
  ⟨"本条例保护的河湟文化包括：", .candidate, ["传统戏剧、曲艺、音乐、舞蹈、绘画、雕塑、书法、民间文学、医药、体育等", "民间节庆、传统礼仪等民俗活动", "河湟地区特有的语言", "民间民居、服饰、用具", "青稞酒、青绣、特色食品、农耕工具等传统工艺和制作技术，工艺美术珍品", "历史文化名村、传统村落、少数民族特色村寨", "红色文化、革命史迹", "历史建筑、城址遗存、传统街巷、历史地段、传统地名", "反映河湟地区社会发展和社会变迁的重大历史事件、历史文化名人的典籍、档案、书画音像、手稿抄本、口传文化等资料", "其他需要保护的河湟文化事项"]⟩
theorem rule_1d37096abfea_4 (e : Evidence) :
    confirmed check_1d37096abfea_4 e = true ↔ e.sameCase = true ∧ e.common check_1d37096abfea_4.head = .yes ∧
      (∃ s ∈ check_1d37096abfea_4.items, matched check_1d37096abfea_4 e s = true) ∧
      (requiresAll check_1d37096abfea_4.mode = true → ∀ s ∈ check_1d37096abfea_4.items, accounted check_1d37096abfea_4 e s = true) :=
  confirmed_iff check_1d37096abfea_4 e
set_option maxRecDepth 4096 in
example : tests check_1d37096abfea_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
