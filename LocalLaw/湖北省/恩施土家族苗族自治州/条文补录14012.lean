import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十一条（节选）　县级传统村落、民族村寨由所在地乡（镇）人民政府、街道办事处根据建议名录申报。
指定主体实际经办的核对
-/
def check_d877b82cdf5d_11 : Rule :=
  ⟨"县级传统村落、民族村寨由", "所在地乡（镇）人民政府、街道办事处", "根据建议名录申报", .routine⟩
theorem rule_d877b82cdf5d_11 (e : Evidence) :
    completed check_d877b82cdf5d_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_d877b82cdf5d_11.scope = .yes ∧
    e.identity check_d877b82cdf5d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d877b82cdf5d_11.office check_d877b82cdf5d_11.task = .yes ∧
    e.recorded check_d877b82cdf5d_11.office check_d877b82cdf5d_11.task = .yes ∧ routeCheck check_d877b82cdf5d_11.route e = .yes :=
  completed_iff check_d877b82cdf5d_11 e
example : tests check_d877b82cdf5d_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十七条（节选）　鼓励保险机构开展茶产业灾害保险服务，引导茶叶生产经营主体参加茶产业灾害保险。
指定主体实际经办的核对
-/
def check_da81aaf6bfe0_17 : Rule :=
  ⟨"鼓励保险机构", "鼓励保险机构", "开展茶产业灾害保险服务，引导茶叶生产经营主体参加茶产业灾害保险", .routine⟩
theorem rule_da81aaf6bfe0_17 (e : Evidence) :
    completed check_da81aaf6bfe0_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_da81aaf6bfe0_17.scope = .yes ∧
    e.identity check_da81aaf6bfe0_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da81aaf6bfe0_17.office check_da81aaf6bfe0_17.task = .yes ∧
    e.recorded check_da81aaf6bfe0_17.office check_da81aaf6bfe0_17.task = .yes ∧ routeCheck check_da81aaf6bfe0_17.route e = .yes :=
  completed_iff check_da81aaf6bfe0_17 e
example : tests check_da81aaf6bfe0_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第五条（节选）　爱卫会各成员单位按照各自职责做好爱国卫生工作。
指定主体实际经办的核对
-/
def check_5dcd7165284e_5 : Rule :=
  ⟨"爱卫会各成员单位", "爱卫会各成员单位", "按照各自职责做好爱国卫生工作", .routine⟩
theorem rule_5dcd7165284e_5 (e : Evidence) :
    completed check_5dcd7165284e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5dcd7165284e_5.scope = .yes ∧
    e.identity check_5dcd7165284e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5dcd7165284e_5.office check_5dcd7165284e_5.task = .yes ∧
    e.recorded check_5dcd7165284e_5.office check_5dcd7165284e_5.task = .yes ∧ routeCheck check_5dcd7165284e_5.route e = .yes :=
  completed_iff check_5dcd7165284e_5 e
example : tests check_5dcd7165284e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十七条（节选）　鼓励公共卫生机构、高等院校及科研机构开展爱国卫生科学研究，推广先进技术，提供指导和服务。
指定主体实际经办的核对
-/
def check_5dcd7165284e_27 : Rule :=
  ⟨"鼓励公共卫生机构、高等院校及科研机构", "鼓励公共卫生机构、高等院校及科研机构", "开展爱国卫生科学研究，推广先进技术，提供指导和服务", .routine⟩
theorem rule_5dcd7165284e_27 (e : Evidence) :
    completed check_5dcd7165284e_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_5dcd7165284e_27.scope = .yes ∧
    e.identity check_5dcd7165284e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5dcd7165284e_27.office check_5dcd7165284e_27.task = .yes ∧
    e.recorded check_5dcd7165284e_27.office check_5dcd7165284e_27.task = .yes ∧ routeCheck check_5dcd7165284e_27.route e = .yes :=
  completed_iff check_5dcd7165284e_27 e
example : tests check_5dcd7165284e_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十四条（节选）　其他相关部门按照各自职责依法进行监督管理。
指定主体实际经办的核对
-/
def check_8aceb647e993_24 : Rule :=
  ⟨"其他相关部门", "其他相关部门", "按照各自职责依法进行监督管理", .routine⟩
theorem rule_8aceb647e993_24 (e : Evidence) :
    completed check_8aceb647e993_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_8aceb647e993_24.scope = .yes ∧
    e.identity check_8aceb647e993_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8aceb647e993_24.office check_8aceb647e993_24.task = .yes ∧
    e.recorded check_8aceb647e993_24.office check_8aceb647e993_24.task = .yes ∧ routeCheck check_8aceb647e993_24.route e = .yes :=
  completed_iff check_8aceb647e993_24 e
example : tests check_8aceb647e993_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第三十二条（节选）　州人民政府根据本条例制定实施办法。
指定主体实际经办的核对
-/
def check_8aceb647e993_32 : Rule :=
  ⟨"州人民政府", "州人民政府", "根据本条例制定实施办法", .routine⟩
theorem rule_8aceb647e993_32 (e : Evidence) :
    completed check_8aceb647e993_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_8aceb647e993_32.scope = .yes ∧
    e.identity check_8aceb647e993_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8aceb647e993_32.office check_8aceb647e993_32.task = .yes ∧
    e.recorded check_8aceb647e993_32.office check_8aceb647e993_32.task = .yes ∧ routeCheck check_8aceb647e993_32.route e = .yes :=
  completed_iff check_8aceb647e993_32 e
example : tests check_8aceb647e993_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第八条（节选）　生态环境主管部门在其职责范围内对酉水河流域水生态环境保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_7d43e321c21c_8 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "在其职责范围内对酉水河流域水生态环境保护工作实施统一监督管理", .routine⟩
theorem rule_7d43e321c21c_8 (e : Evidence) :
    completed check_7d43e321c21c_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d43e321c21c_8.scope = .yes ∧
    e.identity check_7d43e321c21c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d43e321c21c_8.office check_7d43e321c21c_8.task = .yes ∧
    e.recorded check_7d43e321c21c_8.office check_7d43e321c21c_8.task = .yes ∧ routeCheck check_7d43e321c21c_8.route e = .yes :=
  completed_iff check_7d43e321c21c_8 e
example : tests check_7d43e321c21c_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十六条（节选）　酉水河流域的生态环境主管部门对河流上下游交界断面的水质、水量及左右岸的水污染源等进行监测，实现资源共享。
指定主体实际经办的核对
-/
def check_7d43e321c21c_16 : Rule :=
  ⟨"酉水河流域的生态环境主管部门", "酉水河流域的生态环境主管部门", "对河流上下游交界断面的水质、水量及左右岸的水污染源等进行监测，实现资源共享", .routine⟩
theorem rule_7d43e321c21c_16 (e : Evidence) :
    completed check_7d43e321c21c_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d43e321c21c_16.scope = .yes ∧
    e.identity check_7d43e321c21c_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d43e321c21c_16.office check_7d43e321c21c_16.task = .yes ∧
    e.recorded check_7d43e321c21c_16.office check_7d43e321c21c_16.task = .yes ∧ routeCheck check_7d43e321c21c_16.route e = .yes :=
  completed_iff check_7d43e321c21c_16 e
example : tests check_7d43e321c21c_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第五条（节选）　生态环境主管部门对本行政区域内饮用水水源地保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_ed6b243ef825_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内饮用水水源地保护工作实施统一监督管理", .routine⟩
theorem rule_ed6b243ef825_5 (e : Evidence) :
    completed check_ed6b243ef825_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ed6b243ef825_5.scope = .yes ∧
    e.identity check_ed6b243ef825_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ed6b243ef825_5.office check_ed6b243ef825_5.task = .yes ∧
    e.recorded check_ed6b243ef825_5.office check_ed6b243ef825_5.task = .yes ∧ routeCheck check_ed6b243ef825_5.route e = .yes :=
  completed_iff check_ed6b243ef825_5 e
example : tests check_ed6b243ef825_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
