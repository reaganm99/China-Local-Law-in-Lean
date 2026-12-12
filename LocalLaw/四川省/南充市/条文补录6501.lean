import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三十三条（节选）　本条例规定的行政处罚纳入城市管理相对集中行政处罚权的，由城市管理主管部门实施；
明示承办与办理环节
-/
def check_76e0923632b9_33 : Rule :=
  ⟨"本条例规定的行政处罚纳入城市管理相对集中行政处罚权的，", false, .department, "城市管理主管部门", .operation, "实施"⟩
theorem rule_76e0923632b9_33 (e : Evidence) :
    review check_76e0923632b9_33 e = .matched ↔ confirmed check_76e0923632b9_33 e :=
  matched_iff check_76e0923632b9_33 e
example : tests check_76e0923632b9_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第四十三条（节选）　本条例规定的行政处罚，由城市管理主管部门实施。
明示承办与办理环节
-/
def check_421bb1e539e8_43 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "城市管理主管部门", .operation, "实施"⟩
theorem rule_421bb1e539e8_43 (e : Evidence) :
    review check_421bb1e539e8_43 e = .matched ↔ confirmed check_421bb1e539e8_43 e :=
  matched_iff check_421bb1e539e8_43 e
example : tests check_421bb1e539e8_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二条（节选）　本条例所称朱德纪念地，是指位于仪陇县马鞍镇琳琅山、轿顶山区域内，与朱德生平事迹、革命活动密切相关，具有重要历史价值、纪念意义的故居、遗址、纪念场馆、雕塑等设施集中分布区，具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_2e0867b974c7_2 : Rule :=
  ⟨"本条例所称朱德纪念地，是指位于仪陇县马鞍镇琳琅山、轿顶山区域内，与朱德生平事迹、革命活动密切相关，具有重要历史价值、纪念意义的故居、遗址、纪念场馆、雕塑等设施集中分布区，具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_2e0867b974c7_2 (e : Evidence) :
    review check_2e0867b974c7_2 e = .matched ↔ confirmed check_2e0867b974c7_2 e :=
  matched_iff check_2e0867b974c7_2 e
example : tests check_2e0867b974c7_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
