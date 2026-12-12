import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第六十五条（节选）　在乡、村庄规划区内未依法取得乡村建设规划许可证或未按乡村建设规划许可证规定进行建设的，由乡、镇人民政府责令停止建设，
责令事项核对
-/
def check_c9f8eb2faa87_65 : Rule := ⟨"在乡、村庄规划区内未依法取得乡村建设规划许可证或未按乡村建设规划许可证规定进行建设的", "乡、镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_c9f8eb2faa87_65 (e : Evidence) :
    review check_c9f8eb2faa87_65 e = .matched ↔ matched check_c9f8eb2faa87_65 e :=
  matched_iff check_c9f8eb2faa87_65 e
example : tests check_c9f8eb2faa87_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第三十八条（节选）　违反本条例规定，未对设在城市道路上的各种管线的检查井、箱盖或者城市道路附属设施的缺损及时补缺或者修复的，由市政工程设施主管部门责令限期改正，
限期指令核对
-/
def check_58a254635a00_38 : Rule := ⟨"违反本条例规定，未对设在城市道路上的各种管线的检查井、箱盖或者城市道路附属设施的缺损及时补缺或者修复的", "市政工程设施主管部门", "", .deadline, "改正"⟩
theorem rule_58a254635a00_38 (e : Evidence) :
    review check_58a254635a00_38 e = .matched ↔ matched check_58a254635a00_38 e :=
  matched_iff check_58a254635a00_38 e
example : tests check_58a254635a00_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五十五条（节选）　违反本条例第十四条第二款、第三款和第三十五条第五项规定，在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场的，生活垃圾处理单位未按照国家有关规定安装使用监测设备、实时监测污染物的排放情况并公开污染排放数据的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_675c1008128c_55 : Rule := ⟨"违反本条例第十四条第二款、第三款和第三十五条第五项规定，在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场的，生活垃圾处理单位未按照国家有关规定安装使用监测设备、实时监测污染物的排放情况并公开污染排放数据的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_675c1008128c_55 (e : Evidence) :
    review check_675c1008128c_55 e = .matched ↔ matched check_675c1008128c_55 e :=
  matched_iff check_675c1008128c_55 e
example : tests check_675c1008128c_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
