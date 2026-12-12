import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第五十五条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_0e62c40738f6_55 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_0e62c40738f6_55 (e : Evidence) :
    review check_0e62c40738f6_55 e = .met ↔ fulfilled check_0e62c40738f6_55 e :=
  met_iff check_0e62c40738f6_55 e
example : tests check_0e62c40738f6_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十七条（节选）　养犬人放弃饲养的犬只，应当送至犬类留检场所，并办理养犬登记注销手续。
并列行为核对
-/
def check_ed78a2cbabdc_27 : Rule := ⟨"养犬人放弃饲养的犬只，", "送至犬类留检场所", .none, "办理养犬登记注销手续"⟩
theorem rule_ed78a2cbabdc_27 (e : Evidence) :
    review check_ed78a2cbabdc_27 e = .met ↔ fulfilled check_ed78a2cbabdc_27 e :=
  met_iff check_ed78a2cbabdc_27 e
example : tests check_ed78a2cbabdc_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第四条（节选）　市、区人民政府（含葛店经济技术开发区管委会、临空经济区管委会，下同）应当加强对建筑垃圾管理工作的领导，制定建筑垃圾污染环境防治工作规划和资源化利用产业发展规划，并纳入国民经济和社会发展规划，
并列行为核对
-/
def check_e953b6735b21_4 : Rule := ⟨"市、区人民政府（含葛店经济技术开发区管委会、临空经济区管委会，下同）", "加强对建筑垃圾管理工作的领导，制定建筑垃圾污染环境防治工作规划和资源化利用产业发展规划", .none, "纳入国民经济和社会发展规划"⟩
theorem rule_e953b6735b21_4 (e : Evidence) :
    review check_e953b6735b21_4 e = .met ↔ fulfilled check_e953b6735b21_4 e :=
  met_iff check_e953b6735b21_4 e
example : tests check_e953b6735b21_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十九条（节选）　污水处理设施应当安装自动监测设备，与市生态环境主管部门的监控设备联网，并保持正常运行。
并列行为核对
-/
def check_2def3514f422_19 : Rule := ⟨"污水处理设施", "安装自动监测设备，与市生态环境主管部门的监控设备联网", .none, "保持正常运行"⟩
theorem rule_2def3514f422_19 (e : Evidence) :
    review check_2def3514f422_19 e = .met ↔ fulfilled check_2def3514f422_19 e :=
  met_iff check_2def3514f422_19 e
example : tests check_2def3514f422_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十二条（节选）　梁子湖、花马湖水生态环境质量已达到国家地表水Ⅰ类和Ⅱ类的区域，市人民政府应当保证其水质不降低并逐步改善；
并列行为核对
-/
def check_2def3514f422_32 : Rule := ⟨"梁子湖、花马湖水生态环境质量已达到国家地表水Ⅰ类和Ⅱ类的区域，市人民政府", "保证其水质不降低", .none, "逐步改善"⟩
theorem rule_2def3514f422_32 (e : Evidence) :
    review check_2def3514f422_32 e = .met ↔ fulfilled check_2def3514f422_32 e :=
  met_iff check_2def3514f422_32 e
example : tests check_2def3514f422_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
