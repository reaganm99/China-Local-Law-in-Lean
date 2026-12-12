import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第十五条（节选）　石灰岩渗漏地区、枯水期水源严重短缺地区、水源严重污染短期内水质不能达标的地区、因移民搬迁人口大幅度增加等因素导致现有水源严重不足的地区，应当通过寻找新水源、兴建水库、水塘、水窖、雨水集蓄、跨域调水、开发地下水等途径解决水源不足。
明示途径核对
-/
def check_fa45f9e20bd7_15 : Rule := ⟨"石灰岩渗漏地区、枯水期水源严重短缺地区、水源严重污染短期内水质不能达标的地区、因移民搬迁人口大幅度增加等因素导致现有水源严重不足的地区，", .means, "通过", "寻找新水源、兴建水库、水塘、水窖、雨水集蓄、跨域调水、开发地下水等途径", "解决水源不足"⟩
theorem rule_fa45f9e20bd7_15 (e : Evidence) :
    review check_fa45f9e20bd7_15 e = .met ↔ fulfilled check_fa45f9e20bd7_15 e :=
  met_iff check_fa45f9e20bd7_15 e
example : tests check_fa45f9e20bd7_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十三条（节选）　工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水等措施，减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_b5e6b62656eb_23 : Rule := ⟨"工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水等措施", "减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_b5e6b62656eb_23 (e : Evidence) :
    review check_b5e6b62656eb_23 e = .met ↔ fulfilled check_b5e6b62656eb_23 e :=
  met_iff check_b5e6b62656eb_23 e
example : tests check_b5e6b62656eb_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十五条（节选）　储油库、加油站和油罐车、铁路罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_b5e6b62656eb_25 : Rule := ⟨"储油库、加油站和油罐车、铁路罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_b5e6b62656eb_25 (e : Evidence) :
    review check_b5e6b62656eb_25 e = .met ↔ fulfilled check_b5e6b62656eb_25 e :=
  met_iff check_b5e6b62656eb_25 e
example : tests check_b5e6b62656eb_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十九条（节选）　建筑垃圾和渣土消纳场、垃圾中转站、垃圾填埋场和污水处理厂，应当按照相关标准和要求采取防止扬尘和恶臭污染的措施。
遵照依据核对
-/
def check_b5e6b62656eb_39 : Rule := ⟨"建筑垃圾和渣土消纳场、垃圾中转站、垃圾填埋场和污水处理厂，", .source, "按照", "相关标准和要求", "采取防止扬尘和恶臭污染的措施"⟩
theorem rule_b5e6b62656eb_39 (e : Evidence) :
    review check_b5e6b62656eb_39 e = .met ↔ fulfilled check_b5e6b62656eb_39 e :=
  met_iff check_b5e6b62656eb_39 e
example : tests check_b5e6b62656eb_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十三条（节选）　市、县（区）住房和城乡建设部门应当按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，
遵照依据核对
-/
def check_1b6df95c55ff_23 : Rule := ⟨"市、县（区）住房和城乡建设部门", .source, "按照", "国家规定", "将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录"⟩
theorem rule_1b6df95c55ff_23 (e : Evidence) :
    review check_1b6df95c55ff_23 e = .met ↔ fulfilled check_1b6df95c55ff_23 e :=
  met_iff check_1b6df95c55ff_23 e
example : tests check_1b6df95c55ff_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第八条（节选）　市、县（区）人民政府应当按照有关规定，对在陕南民歌保护传承发展中做出突出贡献的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_b5ce8fb7e257_8 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "有关规定", "对在陕南民歌保护传承发展中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_b5ce8fb7e257_8 (e : Evidence) :
    review check_b5ce8fb7e257_8 e = .met ↔ fulfilled check_b5ce8fb7e257_8 e :=
  met_iff check_b5ce8fb7e257_8 e
example : tests check_b5ce8fb7e257_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
