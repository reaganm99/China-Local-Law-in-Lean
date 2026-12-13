import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第八条（节选）　市人民政府及有关部门根据行业共性特点，会同中山市、江门市人民政府及有关部门研究固体废物分行业污染防治政策措施，共同推动有关行业源头减量和资源化利用。
指定主体实际经办的核对
-/
def check_03ce6f31901d_8 : Rule :=
  ⟨"市人民政府及有关部门", "市人民政府及有关部门", "根据行业共性特点，会同中山市、江门市人民政府及有关部门研究固体废物分行业污染防治政策措施，共同推动有关行业源头减量和资源化利用", .routine⟩
theorem rule_03ce6f31901d_8 (e : Evidence) :
    completed check_03ce6f31901d_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_03ce6f31901d_8.scope = .yes ∧
    e.identity check_03ce6f31901d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03ce6f31901d_8.office check_03ce6f31901d_8.task = .yes ∧
    e.recorded check_03ce6f31901d_8.office check_03ce6f31901d_8.task = .yes ∧ routeCheck check_03ce6f31901d_8.route e = .yes :=
  completed_iff check_03ce6f31901d_8 e
example : tests check_03ce6f31901d_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第十二条（节选）　市人民政府会同中山市、江门市人民政府开展固体废物综合利用合作，支持采用先进适用技术，完善固体废物综合利用方式，提高综合利用水平，降低固体废物填埋处置量。
指定主体共同办理的核对
-/
def check_03ce6f31901d_12 : Rule :=
  ⟨"市人民政府", "市人民政府", "会同中山市、江门市人民政府开展固体废物综合利用合作，支持采用先进适用技术，完善固体废物综合利用方式，提高综合利用水平，降低固体废物填埋处置量", .coordination⟩
theorem rule_03ce6f31901d_12 (e : Evidence) :
    completed check_03ce6f31901d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_03ce6f31901d_12.scope = .yes ∧
    e.identity check_03ce6f31901d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03ce6f31901d_12.office check_03ce6f31901d_12.task = .yes ∧
    e.recorded check_03ce6f31901d_12.office check_03ce6f31901d_12.task = .yes ∧ routeCheck check_03ce6f31901d_12.route e = .yes :=
  completed_iff check_03ce6f31901d_12 e
example : tests check_03ce6f31901d_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第五条（节选）　生态环境主管部门依法保护单位和个人的环境权利。
指定主体实际经办的核对
-/
def check_6fe909cd165b_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "依法保护单位和个人的环境权利", .routine⟩
theorem rule_6fe909cd165b_5 (e : Evidence) :
    completed check_6fe909cd165b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6fe909cd165b_5.scope = .yes ∧
    e.identity check_6fe909cd165b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6fe909cd165b_5.office check_6fe909cd165b_5.task = .yes ∧
    e.recorded check_6fe909cd165b_5.office check_6fe909cd165b_5.task = .yes ∧ routeCheck check_6fe909cd165b_5.route e = .yes :=
  completed_iff check_6fe909cd165b_5 e
example : tests check_6fe909cd165b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十二条（节选）　投资者投资建设的港口经营性设施的管理和维护由投资者或者经营人负责。
指定主体实际经办的核对
-/
def check_4ad8bd349c7e_12 : Rule :=
  ⟨"投资者投资建设的港口经营性设施的管理和维护由", "投资者或者经营人", "负责", .routine⟩
theorem rule_4ad8bd349c7e_12 (e : Evidence) :
    completed check_4ad8bd349c7e_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ad8bd349c7e_12.scope = .yes ∧
    e.identity check_4ad8bd349c7e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ad8bd349c7e_12.office check_4ad8bd349c7e_12.task = .yes ∧
    e.recorded check_4ad8bd349c7e_12.office check_4ad8bd349c7e_12.task = .yes ∧ routeCheck check_4ad8bd349c7e_12.route e = .yes :=
  completed_iff check_4ad8bd349c7e_12 e
example : tests check_4ad8bd349c7e_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第七条（节选）　市人民代表大会常务委员会对市人民政府管理社会保险基金的活动进行监督。
指定主体实际经办的核对
-/
def check_dca747e4086d_7 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对市人民政府管理社会保险基金的活动进行监督", .routine⟩
theorem rule_dca747e4086d_7 (e : Evidence) :
    completed check_dca747e4086d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_dca747e4086d_7.scope = .yes ∧
    e.identity check_dca747e4086d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dca747e4086d_7.office check_dca747e4086d_7.task = .yes ∧
    e.recorded check_dca747e4086d_7.office check_dca747e4086d_7.task = .yes ∧ routeCheck check_dca747e4086d_7.route e = .yes :=
  completed_iff check_dca747e4086d_7 e
example : tests check_dca747e4086d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第九条（节选）　市社会保险行政部门对社会保险基金的收支、管理和投资运营情况进行监督检查。
指定主体实际经办的核对
-/
def check_dca747e4086d_9 : Rule :=
  ⟨"市社会保险行政部门", "市社会保险行政部门", "对社会保险基金的收支、管理和投资运营情况进行监督检查", .routine⟩
theorem rule_dca747e4086d_9 (e : Evidence) :
    completed check_dca747e4086d_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_dca747e4086d_9.scope = .yes ∧
    e.identity check_dca747e4086d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dca747e4086d_9.office check_dca747e4086d_9.task = .yes ∧
    e.recorded check_dca747e4086d_9.office check_dca747e4086d_9.task = .yes ∧ routeCheck check_dca747e4086d_9.route e = .yes :=
  completed_iff check_dca747e4086d_9 e
example : tests check_dca747e4086d_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第十三条（节选）　市审计部门对社会保险基金财务收支的真实、合法和效益进行审计监督。
指定主体实际经办的核对
-/
def check_dca747e4086d_13 : Rule :=
  ⟨"市审计部门", "市审计部门", "对社会保险基金财务收支的真实、合法和效益进行审计监督", .routine⟩
theorem rule_dca747e4086d_13 (e : Evidence) :
    completed check_dca747e4086d_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_dca747e4086d_13.scope = .yes ∧
    e.identity check_dca747e4086d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dca747e4086d_13.office check_dca747e4086d_13.task = .yes ∧
    e.recorded check_dca747e4086d_13.office check_dca747e4086d_13.task = .yes ∧ routeCheck check_dca747e4086d_13.route e = .yes :=
  completed_iff check_dca747e4086d_13 e
example : tests check_dca747e4086d_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
