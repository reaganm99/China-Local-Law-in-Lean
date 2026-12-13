import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第三十六条（节选）　城市管理执法主管部门应当会同城市绿化行政主管部门加强城市绿化监督管理，
会同机构与办理环节
-/
def check_ee089d6b8452_36 : Rule :=
  ⟨"城市管理执法主管部门应当", "城市绿化行政主管部门", "加强城市绿化监督管理", false⟩
theorem rule_ee089d6b8452_36 (e : Evidence) :
    review check_ee089d6b8452_36 e = .matched ↔ confirmed check_ee089d6b8452_36 e :=
  matched_iff check_ee089d6b8452_36 e
example : tests check_ee089d6b8452_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十三条（节选）　充电基础设施建设技术规定由市人民政府住房和城乡建设主管部门会同相关部门制定，
会同机构与办理环节
-/
def check_3d6189a46710_13 : Rule :=
  ⟨"充电基础设施建设技术规定由市人民政府住房和城乡建设主管部门", "相关部门", "制定", false⟩
theorem rule_3d6189a46710_13 (e : Evidence) :
    review check_3d6189a46710_13 e = .matched ↔ confirmed check_3d6189a46710_13 e :=
  matched_iff check_3d6189a46710_13 e
example : tests check_3d6189a46710_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三十三条（节选）　市市场监督管理部门会同商务主管部门推动柳州螺蛳粉集体商标注册、运用和保护。
会同机构与办理环节
-/
def check_5515cb2c5de3_33 : Rule :=
  ⟨"市市场监督管理部门", "商务主管部门", "推动柳州螺蛳粉集体商标注册、运用和保护", false⟩
theorem rule_5515cb2c5de3_33 (e : Evidence) :
    review check_5515cb2c5de3_33 e = .matched ↔ confirmed check_5515cb2c5de3_33 e :=
  matched_iff check_5515cb2c5de3_33 e
example : tests check_5515cb2c5de3_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五十一条（节选）　法规解释草案由常务委员会法制工作机构会同有关的专门委员会研究拟订，
会同机构与办理环节
-/
def check_625dff11d637_51 : Rule :=
  ⟨"法规解释草案由常务委员会法制工作机构", "有关的专门委员会", "研究拟订", false⟩
theorem rule_625dff11d637_51 (e : Evidence) :
    review check_625dff11d637_51 e = .matched ↔ confirmed check_625dff11d637_51 e :=
  matched_iff check_625dff11d637_51 e
example : tests check_625dff11d637_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
