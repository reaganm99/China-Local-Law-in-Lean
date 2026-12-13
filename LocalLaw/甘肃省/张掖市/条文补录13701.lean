import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第二十三条（节选）　违反本条例规定，给七彩丹霞造成损失的，由市人民政府、临泽县人民政府、肃南县人民政府有关部门责令赔偿损失。
责令事项及前提核对
-/
def check_b7e42252e9a9_23 : Rule :=
  ⟨"违反本条例规定，给七彩丹霞造成损失的", "由市人民政府、临泽县人民政府、肃南县人民政府有关部门责令赔偿损失", .rectify⟩
theorem rule_b7e42252e9a9_23 (e : Evidence) :
    inspectCase check_b7e42252e9a9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7e42252e9a9_23.situation = .yes ∧ e.responseScope check_b7e42252e9a9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7e42252e9a9_23.branch e = .yes ∧
    e.record check_b7e42252e9a9_23.branch check_b7e42252e9a9_23.response = .yes :=
  documented_iff check_b7e42252e9a9_23 e
example : tests check_b7e42252e9a9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第五十条（节选）　违反本条例规定，随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧农村生活垃圾的，由生态环境主管部门按照生态环境法典等法律法规予以处罚。
处罚条件及认定核对
-/
def check_93011bd100b7_50 : Rule :=
  ⟨"违反本条例规定，随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧农村生活垃圾的", "由生态环境主管部门按照生态环境法典等法律法规予以处罚", .impose⟩
theorem rule_93011bd100b7_50 (e : Evidence) :
    inspectCase check_93011bd100b7_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93011bd100b7_50.situation = .yes ∧ e.responseScope check_93011bd100b7_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93011bd100b7_50.branch e = .yes ∧
    e.record check_93011bd100b7_50.branch check_93011bd100b7_50.response = .yes :=
  documented_iff check_93011bd100b7_50 e
example : tests check_93011bd100b7_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十九条（节选）　违反本条例第十二条、第二十条规定，有未经批准擅自取用地下水、未按照取水许可规定取用地下水、未安装计量设施、计量设施不合格或者运行不正常、擅自拆除和更换计量设施等行为的，依照《中华人民共和国水法》和国务院《地下水管理条例》、《节约用水条例》等法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_1df3539796b1_29 : Rule :=
  ⟨"违反本条例第十二条、第二十条规定，有未经批准擅自取用地下水、未按照取水许可规定取用地下水、未安装计量设施、计量设施不合格或者运行不正常、擅自拆除和更换计量设施等行为的", "依照《中华人民共和国水法》和国务院《地下水管理条例》、《节约用水条例》等法律、行政法规的规定处罚", .refer⟩
theorem rule_1df3539796b1_29 (e : Evidence) :
    inspectCase check_1df3539796b1_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1df3539796b1_29.situation = .yes ∧ e.responseScope check_1df3539796b1_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1df3539796b1_29.branch e = .yes ∧
    e.record check_1df3539796b1_29.branch check_1df3539796b1_29.response = .yes :=
  documented_iff check_1df3539796b1_29 e
example : tests check_1df3539796b1_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第六十条（节选）　违反本条例第三十条、第三十一条规定，销售超过污染物排放标准的机动车（船）、非道路移动机械、发动机的，由市、县（区）市场监督管理部门没收违法所得，并处货值金额三倍以下的罚款，没收销毁无法达到污染物排放标准的机动车（船）、非道路移动机械、发动机。
处罚条件及认定核对
-/
def check_6f8457095d3f_60 : Rule :=
  ⟨"违反本条例第三十条、第三十一条规定，销售超过污染物排放标准的机动车（船）、非道路移动机械、发动机的", "由市、县（区）市场监督管理部门没收违法所得，并处货值金额三倍以下的罚款，没收销毁无法达到污染物排放标准的机动车（船）、非道路移动机械、发动机", .impose⟩
theorem rule_6f8457095d3f_60 (e : Evidence) :
    inspectCase check_6f8457095d3f_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f8457095d3f_60.situation = .yes ∧ e.responseScope check_6f8457095d3f_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f8457095d3f_60.branch e = .yes ∧
    e.record check_6f8457095d3f_60.branch check_6f8457095d3f_60.response = .yes :=
  documented_iff check_6f8457095d3f_60 e
example : tests check_6f8457095d3f_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
